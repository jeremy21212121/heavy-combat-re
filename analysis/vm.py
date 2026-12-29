#!/usr/bin/env python3
"""Drive a headless QEMU FreeDOS VM through its monitor socket.

  vm.py start <workdir> [extra qemu args...]   boot (needs <workdir>/boot.img, c.img)
  vm.py mon   <workdir> "<monitor command>"
  vm.py shot  <workdir> <name>                 screendump -> <workdir>/shots/<name>.png
  vm.py keys  <workdir> k1 k2 ...              send keys (qemu key names), 120ms apart
  vm.py type  <workdir> "text"                 type a string
  vm.py quit  <workdir>
  vm.py wait_shots <workdir> <every_sec> <count> <prefix>   periodic screenshots
"""
import os
import socket
import subprocess
import sys
import time

from PIL import Image

QEMU = '/usr/bin/qemu-system-x86_64'


def mon_sock(wd):
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.connect(os.path.join(wd, 'mon.sock'))
    s.settimeout(0.5)
    return s


def mon(wd, cmd, wait=1.0):
    s = mon_sock(wd)
    time.sleep(0.05)
    try:
        while True:
            s.recv(65536)
    except Exception:
        pass
    s.sendall((cmd + '\n').encode())
    out = b''
    t0 = time.time()
    while time.time() - t0 < wait:
        try:
            d = s.recv(65536)
            if not d:
                break
            out += d
            if b'(qemu)' in out:
                break
        except socket.timeout:
            pass
    s.close()
    return out.decode('utf-8', 'replace')


def start(wd):
    log = open(os.path.join(wd, 'qemu.log'), 'ab')
    args = [QEMU, '-machine', 'pc', '-cpu', 'pentium', '-m', '32', '-rtc', 'base=localtime', '-boot', 'a',
            '-fda', os.path.join(wd, 'boot.img'),
            '-drive', 'file=' + os.path.join(wd, 'c.img') + ',format=raw,cache=writethrough,if=ide,index=0,media=disk',
            '-display', 'none', '-vga', 'std',
            '-monitor', 'unix:' + os.path.join(wd, 'mon.sock') + ',server,nowait',
            '-serial', 'none', '-parallel', 'none', '-net', 'none']
    extra = sys.argv[3:]
    args += extra
    p = subprocess.Popen(args, stdout=log, stderr=log, start_new_session=True)
    open(os.path.join(wd, 'qemu.pid'), 'w').write(str(p.pid))
    time.sleep(1.5)
    return p.pid


def shot(wd, name):
    os.makedirs(os.path.join(wd, 'shots'), exist_ok=True)
    ppm = os.path.join(wd, 'shots', name + '.ppm')
    mon(wd, 'screendump "%s"' % ppm, 1.0)
    for _ in range(20):
        if os.path.exists(ppm) and os.path.getsize(ppm) > 100:
            break
        time.sleep(0.2)
    png = os.path.join(wd, 'shots', name + '.png')
    if os.path.exists(ppm):
        Image.open(ppm).convert('RGB').save(png)
    return png


KEYMAP = {
    ' ': 'spc', '\n': 'ret', '\r': 'ret', '.': 'dot', ',': 'comma', '-': 'minus', '=': 'equal',
    ';': 'semicolon', '/': 'slash', '\\': 'backslash', "'": 'apostrophe', '[': 'bracketleft',
    ']': 'bracketright', '`': 'grave_accent', ':': 'shift-semicolon', '_': 'shift-minus',
    '*': 'shift-8', '?': 'shift-slash', '"': 'shift-apostrophe', '+': 'shift-equal', '>': 'shift-dot',
    '<': 'shift-comma', '!': 'shift-1', '@': 'shift-2', '#': 'shift-3', '$': 'shift-4', '%': 'shift-5',
    '^': 'shift-6', '&': 'shift-7', '(': 'shift-8', ')': 'shift-9',
}


def keys(wd, ks):
    for k in ks:
        mon(wd, 'sendkey %s' % k, 0.25)
        time.sleep(0.12)


def type_text(wd, text):
    for ch in text:
        k = KEYMAP.get(ch, 'shift-' + ch.lower() if ch.isupper() else ch.lower())
        mon(wd, 'sendkey %s' % k, 0.25)
        time.sleep(0.05)


if __name__ == '__main__':
    cmd, wd = sys.argv[1], sys.argv[2]
    if cmd == 'start':
        print('pid', start(wd))
    elif cmd == 'mon':
        print(mon(wd, sys.argv[3], float(sys.argv[4]) if len(sys.argv) > 4 else 1.0))
    elif cmd == 'shot':
        print(shot(wd, sys.argv[3]))
    elif cmd == 'keys':
        keys(wd, sys.argv[3:])
    elif cmd == 'type':
        type_text(wd, sys.argv[3])
    elif cmd == 'quit':
        print(mon(wd, 'quit', 1.0))
    elif cmd == 'wait_shots':
        every, count, prefix = float(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
        for i in range(count):
            time.sleep(every)
            print(shot(wd, '%s_%02d' % (prefix, i)))
