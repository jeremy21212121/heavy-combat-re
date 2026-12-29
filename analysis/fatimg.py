#!/usr/bin/env python3
"""Minimal FAT12/FAT16 image tool (no external deps): create, list, put, get.

Used to exchange files with the QEMU FreeDOS VM used for analysis.
Usage:
  fatimg.py mk  <img> <size_mb>            create FAT16 image
  fatimg.py ls  <img> [subdir]             list files
  fatimg.py get <img> <name> <out>         extract file
  fatimg.py put <img> <hostfile> <name>    store file (8.3 name)
"""
import struct
import sys


class Fat:
    def __init__(self, path):
        raw = bytearray(open(path, 'rb').read())
        self.prefix = bytearray()
        base = 0
        if raw[510:512] == b'\x55\xAA' and raw[0] not in (0xEB, 0xE9):
            # MBR with partition table: use first FAT partition
            for i in range(4):
                e = raw[446 + i * 16:446 + (i + 1) * 16]
                if e[4] in (0x01, 0x04, 0x06, 0x0E):
                    base = struct.unpack('<I', e[8:12])[0] * 512
                    break
        self.prefix = raw[:base]
        self.d = raw[base:]
        b = self.d
        self.bps = struct.unpack('<H', b[11:13])[0]
        self.spc = b[13]
        self.resv = struct.unpack('<H', b[14:16])[0]
        self.nfats = b[16]
        self.rootents = struct.unpack('<H', b[17:19])[0]
        self.tot16 = struct.unpack('<H', b[19:21])[0]
        self.fatsz = struct.unpack('<H', b[22:24])[0]
        self.tot32 = struct.unpack('<I', b[32:36])[0]
        self.total = self.tot16 or self.tot32
        self.fat_type = 12 if self.fatsz * self.bps * 8 / 3 * self.spc > self.total else 16
        if self.total < 4085:
            self.fat_type = 12
        elif self.total < 65525:
            self.fat_type = 16
        else:
            self.fat_type = 32
        self.root_off = (self.resv + self.nfats * self.fatsz) * self.bps
        self.root_secs = (self.rootents * 31 + self.bps) // self.bps
        self.data_off = self.root_off + self.root_secs * self.bps
        self.cluster_size = self.spc * self.bps

    def fat_entry(self, n):
        off = self.resv * self.bps
        if self.fat_type == 12:
            i = n * 3 // 2
            v = struct.unpack('<H', self.d[off + i:off + i + 2])[0]
            return (v >> 4) if n & 1 else (v & 0xFFF)
        return struct.unpack('<H', self.d[off + n * 2:off + n * 2 + 2])[0]

    def set_fat_entry(self, n, val):
        for f in range(self.nfats):
            off = (self.resv + f * self.fatsz) * self.bps
            if self.fat_type == 12:
                i = n * 3 // 2
                v = struct.unpack('<H', self.d[off + i:off + i + 2])[0]
                if n & 1:
                    v = (v & 0xFFF) | ((val & 0xFFF) << 4)
                else:
                    v = (v & 0xF000) | (val & 0xFFF)
                self.d[off + i:off + i + 2] = struct.pack('<H', v)
            else:
                self.d[off + n * 2:off + n * 2 + 2] = struct.pack('<H', val & 0xFFFF)

    def chain(self, first):
        out = []
        n = first
        while 2 <= n < 0xFF8 if self.fat_type == 16 else 2 <= n < 0xFF8:
            out.append(n)
            n = self.fat_entry(n)
            if n >= 0xFF8 or len(out) > 200000:
                break
        return out

    def free_chain_count(self):
        return None

    def read_chain(self, first, size):
        data = b''
        for n in self.chain(first):
            s = self.data_off + (n - 2) * self.cluster_size
            data += bytes(self.d[s:s + self.cluster_size])
        return data[:size] if size is not None else data

    def alloc_free(self, count):
        nmax = (self.fatsz * self.bps * 2) if self.fat_type == 16 else (self.fatsz * self.bps * 3 // 2)
        free = []
        for n in range(2, nmax):
            if self.fat_entry(n) == 0:
                free.append(n)
                if len(free) == count:
                    return free
        raise RuntimeError('disk full')

    def find_free_dirent(self, dir_off, dir_size):
        for i in range(dir_size // 32):
            e = self.d[dir_off + i * 32:dir_off + i * 32 + 32]
            if e[0] in (0x00, 0xE5):
                return dir_off + i * 32
        raise RuntimeError('directory full')

    def put(self, hostfile, name, dir_off=None, dir_size=None, dir_cluster=None):
        if dir_off is None:
            dir_off, dir_size = self.root_off, self.rootents * 32
        data = open(hostfile, 'rb').read()
        nclus = (len(data) + self.cluster_size - 1) // self.cluster_size
        nclus = max(nclus, 1)
        cl = self.alloc_free(nclus)
        for i, n in enumerate(cl):
            self.set_fat_entry(n, cl[i + 1] if i + 1 < len(cl) else 0xFFFF)
        padded = data + b'\0' * (nclus * self.cluster_size - len(data))
        for i, n in enumerate(cl):
            s = self.data_off + (n - 2) * self.cluster_size
            self.d[s:s + self.cluster_size] = padded[i * self.cluster_size:(i + 1) * self.cluster_size]
        e = self.find_free_dirent(dir_off, dir_size)
        base, _, ext = name.partition('.')
        de = ('%-3s' % base.upper()).ljust(8).encode() + ('%-3s' % ext.upper()).ljust(3).encode()
        de += bytes([0x20]) + bytes(14)               # attr archive, reserved/times zero (15 bytes)
        de += struct.pack('<HI', cl[0], len(data))   # first cluster, size
        assert len(de) == 32
        self.d[e:e + 32] = de

    def find_dirent(self, name, dir_off=None, dir_size=None):
        if dir_off is None:
            dir_off, dir_size = self.root_off, self.rootents * 32
        for i in range(dir_size // 32):
            e = dir_off + i * 32
            d = self.d[e:e + 32]
            if d[0] in (0x00, 0xE5) or (d[11] & 0x08):
                continue
            nm = d[0:8].decode('ascii', 'replace').rstrip() + ('.' + d[8:11].decode('ascii', 'replace').rstrip() if d[8:11].strip() else '')
            if nm.lower() == name.lower():
                return e
        return None

    def replace(self, hostfile, name):
        """Overwrite an existing file with new content (new cluster chain)."""
        e = self.find_dirent(name)
        if e is None:
            self.put(hostfile, name)
            return
        old_first = struct.unpack('<H', self.d[e + 26:e + 28])[0]
        for n in self.chain(old_first):
            self.set_fat_entry(n, 0)
        self.d[e] = 0xE5
        self.put(hostfile, name)

    def save(self, path):
        open(path, 'wb').write(bytes(self.prefix) + bytes(self.d))

    def ls(self, dir_off=None, dir_size=None, prefix=''):
        if dir_off is None:
            dir_off, dir_size = self.root_off, self.rootents * 32
        out = []
        for i in range(dir_size // 32):
            e = self.d[dir_off + i * 32:dir_off + i * 32 + 32]
            if e[0] in (0x00, 0xE5) or e[11] & 0x08 or e[11] & 0x10 and e[0] == ord('.'):
                continue
            name = e[0:8].decode('ascii', 'replace').rstrip() + ('.' + e[8:11].decode('ascii', 'replace').rstrip() if e[8:11].strip() else '')
            cl = struct.unpack('<H', e[26:28])[0]
            size = struct.unpack('<I', e[28:32])[0]
            attr = e[11]
            if attr & 0x10:
                out.append('%-20s <DIR>' % (prefix + name))
                secs = self.read_chain(cl, None)
                out += self._ls_bytes(secs, prefix + name + '\\')
            else:
                out.append('%-20s %8d  cl=%d' % (prefix + name, size, cl))
        return out

    def _ls_bytes(self, dirdata, prefix):
        out = []
        for i in range(len(dirdata) // 32):
            e = dirdata[i * 32:i * 32 + 32]
            if e[0] in (0x00, 0xE5) or (e[11] & 0x08):
                continue
            name = e[0:8].decode('ascii', 'replace').rstrip() + ('.' + e[8:11].decode('ascii', 'replace').rstrip() if e[8:11].strip() else '')
            if name.startswith('.'):
                continue
            cl = struct.unpack('<H', e[26:28])[0]
            size = struct.unpack('<I', e[28:32])[0]
            if e[11] & 0x10:
                out.append('%-20s <DIR>' % (prefix + name))
                out += self._ls_bytes(self.read_chain(cl, None), prefix + name + '\\')
            else:
                out.append('%-20s %8d  cl=%d' % (prefix + name, size, cl))
        return out

    def get(self, name, dir_off=None, dir_size=None):
        """Return (data, subdir_list) for a file or directory path like 'dir\\file'."""
        parts = name.replace('/', '\\').split('\\')
        off, size, cluster = (self.root_off, self.rootents * 32, None)
        dirdata = bytes(self.d[off:off + size])
        for k, p in enumerate(parts):
            target = None
            for i in range(len(dirdata) // 32):
                e = dirdata[i * 32:i * 32 + 32]
                if e[0] in (0x00, 0xE5) or (e[11] & 0x08):
                    continue
                nm = e[0:8].decode('ascii', 'replace').rstrip() + ('.' + e[8:11].decode('ascii', 'replace').rstrip() if e[8:11].strip() else '')
                if nm.lower() == p.lower():
                    target = e
                    break
            if target is None:
                return None
            cl = struct.unpack('<H', target[26:28])[0]
            sz = struct.unpack('<I', target[28:32])[0]
            if k == len(parts) - 1:
                if target[11] & 0x10:
                    return self.read_chain(cl, None)
                return self.read_chain(cl, sz)
            dirdata = self.read_chain(cl, None)
        return None


def mkfat(path, size_mb):
    size = size_mb * 1024 * 1024
    bps = 512
    total = size // bps
    spc = 4 if size_mb <= 16 else 8
    rootents = 512
    nfats = 2
    reserved = 1
    fat_type = 16
    # sectors per FAT: (clusters * 2 / bps) + slack
    clusters = total // spc
    fatsz = (clusters * 2 + bps - 1) // bps + 1
    boot = bytearray(512)
    boot[0:3] = b'\xEB\x3C\x90'
    boot[3:11] = b'MSDOS5.0'
    struct.pack_into('<H', boot, 11, bps)
    boot[13] = spc
    struct.pack_into('<H', boot, 14, reserved)
    boot[16] = nfats
    struct.pack_into('<H', boot, 17, rootents)
    struct.pack_into('<H', boot, 19, total if total < 65536 else 0)
    boot[21] = 0xF8
    struct.pack_into('<H', boot, 22, fatsz)
    struct.pack_into('<H', boot, 24, 32)
    struct.pack_into('<H', boot, 26, 2)
    struct.pack_into('<I', boot, 32, total if total >= 65536 else 0)
    boot[510:512] = b'\x55\xAA'
    img = bytearray(size)
    img[0:512] = boot
    fat0 = bytearray(fatsz * bps)
    fat0[0:3] = b'\xF8\xFF\xFF'
    for f in range(nfats):
        img[(reserved + f * fatsz) * bps:(reserved + (f + 1) * fatsz) * bps] = fat0
    # MBR: one primary FAT16 partition starting at sector 63
    heads, spt = 255, 63
    start_lba = 63
    nlba = total
    end_lba = start_lba + nlba - 1
    def chs(lba):
        cyl = lba // (heads * spt); rem = lba % (heads * spt)
        h = rem // spt; sec = rem % spt + 1
        return bytes([h, (sec & 0x3F) | (((cyl >> 8) & 3) << 6), cyl & 0xFF])
    mbr = bytearray(63 * 512)
    ent = bytes([0x80]) + chs(start_lba) + bytes([0x06]) + chs(end_lba) + struct.pack('<II', start_lba, nlba)
    mbr[446:446 + 16] = ent
    mbr[510:512] = b'\x55\xAA'
    open(path, 'wb').write(bytes(mbr) + bytes(img))


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'mk':
        mkfat(sys.argv[2], int(sys.argv[3]))
        print('created', sys.argv[2])
    else:
        f = Fat(sys.argv[2])
        if cmd == 'ls':
            print('\n'.join(f.ls()))
        elif cmd == 'get':
            data = f.get(sys.argv[3])
            if data is None:
                print('not found'); sys.exit(1)
            open(sys.argv[4], 'wb').write(data)
            print('wrote', sys.argv[4], len(data))
        elif cmd == 'replace':
            f.replace(sys.argv[3], sys.argv[4])
            f.save(sys.argv[2])
            print('replaced', sys.argv[4])
        elif cmd == 'put':
            f.put(sys.argv[3], sys.argv[4])
            f.save(sys.argv[2])
            print('put', sys.argv[4])
