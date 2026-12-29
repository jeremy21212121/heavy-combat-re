#!/usr/bin/env python3
"""Export Heavy Combat's assets into standard formats.

  PCX          -> PNG                      (Pillow reads PCX natively)
  DWD / *SND.HC -> WAV                      (DiamondWare Digitized: 8-bit signed mono PCM,
                                             54-byte header, sample rate at +32; the .HC files are
                                             concatenated banks of several DWD sounds)
  A / HC sprites -> PNG sprite sheets       (custom RLE: byte < 0xFE = literal pixel, 0xFF = skip one,
                                             0xFE cnt val = run of cnt pixels (val 0xFF = skip/transparent)).
                                             Frame size = 2-byte width,height header, or the blit loops for
                                             header-less files; digit/letter frames use the tables in HC.EXE.
  SGAME*.HC    -> text dump of the 400-byte save record
"""
import os
import struct
import sys
import wave

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mz import MZ

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', 'HvyCom95')             # the game files (not part of this repository)
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'export')
os.makedirs(OUT, exist_ok=True)
os.makedirs(OUT + '/pcx', exist_ok=True)
os.makedirs(OUT + '/sound', exist_ok=True)
os.makedirs(OUT + '/sprites', exist_ok=True)

DWD_SIG = b'DiamondWare Digitized\n\x00\x1a'


def export_pcx():
    for fn in sorted(os.listdir(SRC)):
        if fn.lower().endswith('.pcx'):
            im = Image.open(os.path.join(SRC, fn))
            print('  %-12s %dx%d mode=%s' % (fn, im.size[0], im.size[1], im.mode))
            im.convert('RGB').save('%s/pcx/%s.png' % (OUT, os.path.splitext(fn)[0]))


def dwd_headers(d):
    """Yield (offset, rate, length) for each DWD sound in a buffer."""
    i = d.find(DWD_SIG)
    while i != -1:
        rate = struct.unpack('<H', d[i + 32:i + 34])[0]
        length = struct.unpack('<I', d[i + 38:i + 42])[0]
        yield i, rate, length
        i = d.find(DWD_SIG, i + 1)


def export_sound():
    for fn in sorted(os.listdir(SRC)):
        if not (fn.lower().endswith('.dwd') or fn.lower() in ('snd.hc', 'snd3.hc')):
            continue
        d = open(os.path.join(SRC, fn), 'rb').read()
        hs = list(dwd_headers(d))
        for n, (off, rate, length) in enumerate(hs):
            pcm = d[off + 54: off + 54 + length]
            name = os.path.splitext(fn)[0] if len(hs) == 1 else '%s_%d' % (os.path.splitext(fn)[0], n)
            with wave.open('%s/sound/%s.wav' % (OUT, name), 'wb') as w:
                w.setnchannels(1)
                w.setsampwidth(1)
                w.setframerate(rate)
                w.writeframes(pcm)
            print('  %-14s rate=%5d samples=%6d (%.2fs)' % (name, rate, length, length / rate))


# 256-colour VGA palette: taken from the title screen PCX so sprites look as in-game.
def game_palette(pcx_path):
    """RGB palette as the game shows it.  The PCX files store 0..255 components (non-standard);
    the game writes them to the VGA DAC shifted right by 2, so scale them down the same way."""
    pal = Image.open(pcx_path).getpalette()
    return [(v >> 2) << 2 for v in pal]


PALETTE = game_palette(os.path.join(SRC, 'HCTITLE6.PCX'))


def to_image(px, width, height=None):
    if height is None:
        height = (len(px) + width - 1) // width
    rows = [PALETTE[i * 3:i * 3 + 3] for i in range(256)]
    data = bytearray()
    for v in px[:width * height]:
        if v < 0:
            data += b'\xff\x00\xff\x00'
        else:
            data += bytes(rows[v]) + b'\xff'
    data += b'\xff\x00\xff\x00' * (width * height - len(px[:width * height]))
    return Image.frombytes('RGBA', (width, height), bytes(data))


# ---- sprites -------------------------------------------------------------
# A sprite file is a stream of RLE-compressed frames.  Files that begin with a run
# token (0xFE) have no header; the others start with a 2-byte width,height header that
# the game skips (loadfile seek=2).  Frame size comes from the header or, for the
# header-less files, from the blit loops in HC.EXE.
HEADERLESS = {
    'NUM.HC': (50, 20), 'SNUM.HC': (50, 33), 'HCA-Z.A': (50, 10),
    'SBMRL.HC': (90, 60), 'SBMRR.HC': (90, 60), 'ENM.A': (90, 60), 'ERAD.A': (90, 60), 'SOL.A': (90, 60),
    'JEEPR.HC': (150, 100), 'JEEPL.HC': (150, 100),
    'HCENABLE.A': (85, 33),
}
# glyph/digit offset tables inside HC.EXE's DATA segment (relative to the loaded file)
TABLES = {  'HCA-Z.A': (0xBAE, 0xFA61, 26), 'SNUM.HC': (0xBAE, 0xFA95, 10), 'NUM.HC': (0xBAE, 0xFAA9, 10) }


def rle_frames(d, frame_px, offsets=None):
    """Decode a sprite file into frames of frame_px pixels.

    A frame ends exactly when frame_px pixels have been produced; the remainder of a
    run token crossing the boundary is discarded (that is how the game's blitters work).
    Returns (pixel lists, byte offsets)."""
    frames, offs = [], []
    i, n = 0, len(d)
    k = 0
    while i < n:
        if offsets is not None:
            if k >= len(offsets) or offsets[k] >= n:
                break
            i = offsets[k]
        offs.append(i)
        px = []
        while len(px) < frame_px and i < n:
            b = d[i]
            i += 1
            if b == 0xFE:
                cnt, val = d[i], d[i + 1]
                i += 2
                px += [-1] * cnt if val == 0xFF else [val] * cnt
            elif b == 0xFF:
                px.append(-1)
            else:
                px.append(b)
        frames.append(px[:frame_px])
        k += 1
    return frames, offs


def sheet(frames, w, h, per_row=6, scale=1):
    cols = min(per_row, len(frames))
    rows_n = (len(frames) + cols - 1) // cols
    gap = 2
    im = Image.new('RGBA', (cols * (w + gap), rows_n * (h + gap)), (255, 0, 255, 255))
    for k, px in enumerate(frames):
        im.paste(to_image(px, w, h), ((k % cols) * (w + gap), (k // cols) * (h + gap)))
    if scale != 1:
        im = im.resize((im.size[0] * scale, im.size[1] * scale), Image.NEAREST)
    return im


def export_sprites():
    mz = MZ()
    index = []
    for fn in sorted(os.listdir(SRC)):
        if not fn.lower().endswith(('.a', '.hc')) or fn.lower().startswith('sgame'):
            continue
        if fn.upper() in ('SND.HC', 'SND3.HC'):
            continue
        d = open(os.path.join(SRC, fn), 'rb').read()
        if fn.upper() in HEADERLESS:
            w, h = HEADERLESS[fn.upper()]
        else:
            w, h = d[0], d[1]
            d = d[2:]
        offsets = None
        if fn.upper() in TABLES:
            seg, off, cnt = TABLES[fn.upper()]
            offsets = list(struct.unpack('<%dH' % cnt, mz.read(seg, off, cnt * 2)))
        frames, offs = rle_frames(d, w * h, offsets)
        im = sheet(frames, w, h)
        im.save('%s/sprites/%s.png' % (OUT, os.path.splitext(fn)[0]))
        index.append('%-12s %2dx%-3d frames=%3d  offsets: %s' % (
            fn, w, h, len(frames), ' '.join(str(o) for o in offs)))
        print('  %-12s %2dx%-3d frames=%3d' % (fn, w, h, len(frames)))
    open(OUT + '/sprites/INDEX.txt', 'w').write('\n'.join(index) + '\n')


def dump_saves():
    """Save-game name: 23 bytes, 1..26 = A..Z, 0 = space (see draw_slot_names/save_game_screen)."""
    def name(b):
        return ''.join(chr(64 + c) if 1 <= c <= 26 else ' ' for c in b).rstrip()

    lines = []
    for fn in ('SGAME1.HC', 'SGAME2.HC', 'SGAME3.HC', 'SGAME4.HC'):
        p = os.path.join(SRC, fn)
        if not os.path.exists(p):
            continue
        d = open(p, 'rb').read()
        w = struct.unpack('<%dH' % ((len(d) - 23) // 2), d[23:23 + ((len(d) - 23) // 2) * 2])
        lines.append('%s: name=%r size=%d' % (fn, name(d[:23]), len(d)))
        lines.append('  SPR state  (68 words): ' + ' '.join(str(x) for x in w[:68]))
        lines.append('  WORLD state(62 words): ' + ' '.join(str(x) for x in w[68:130]))
        lines.append('  DATA state (29 words): ' + ' '.join(str(x) for x in w[130:159]))
        lines.append('  enemy block: ' + ' '.join(str(x) for x in w[159:]))
    open(OUT + '/saved_games.txt', 'w').write('\n'.join(lines) + '\n')


if __name__ == '__main__':
    print('PCX:'); export_pcx()
    print('Sound:'); export_sound()
    print('Sprites:'); export_sprites()
    dump_saves()
    print('exported to', OUT)
