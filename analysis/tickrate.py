#!/usr/bin/env python3
"""Measure how many timer ticks per guest-second HEAVY COMBAT actually processes.

The Sound Toolkit timer raises 72.8 ticks/s (PIT divisor 16384), but the game handles
at most one tick per pass through its main loop and every pass ends with a
vertical-retrace wait, so the effective rate depends on CPU speed.

No debugger needed: the monitor reads three values while the VM runs
  - BIOS tick counter     0x46C          (18.2065 Hz DOS clock) -> guest time
  - STK tick counter      STK+4          (raised by the 72.8 Hz timer)
  - scroll_flags          DATA:0xFA45    (incremented once per processed tick)
and the script reports the rates between two samples.

  vm.py start <dir> ... -gdb tcp:127.0.0.1:1234 [-icount shift=N,sleep=on]   (icount = CPU speed)
  tickrate.py <workdir> patch        optional: lives never reach 0, so the demo never ends
  (start the demo, then:)            tickrate.py <workdir> [guest seconds]
"""
import os
import re
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import vm

CODE_SEG = 0x546                                        # HC.EXE code segment in this VM (same boot every time)
BIOS = 0x46C
STK = (CODE_SEG + 0x866) * 16 + 4                       # dword tick counter of the STK timer
SCROLL = (CODE_SEG + 0xBAE) * 16 + 0xFA45               # word: scroll_flags, +1 per processed tick


def rd(wd, addr, size):
    out = vm.mon(wd, 'xp /1x%s 0x%x' % (size, addr), 0.5)
    m = re.search(r':\s*(0x[0-9a-f]+)', out)
    if not m:
        raise SystemExit('monitor read failed: %r' % out)
    return int(m.group(1), 16)


def sample(wd):
    """(bios_mid, scroll_flags, stk_counter); the BIOS clock is read before and after
    the other two and averaged to cancel the sampling delay."""
    b0 = rd(wd, BIOS, 'w')
    s = rd(wd, SCROLL, 'h')
    k = rd(wd, STK, 'w')
    b1 = rd(wd, BIOS, 'w')
    return b0 + (b1 - b0) / 2.0, s, k


def keepalive(wd):
    """Patch the running game (VM memory only) so lives never reach 0: the demo then
    runs until ESC.  'dec word[lives]' at 0x5C20 (4 bytes) is replaced by NOPs."""
    from gdbstub import Stub
    st = Stub()
    a = CODE_SEG * 16 + 0x5C20
    if st.mem(a, 4) != bytes.fromhex('ff0ef0ad'):
        raise SystemExit('unexpected code at %05X' % a)
    print('patch:', st.pkt('M%x,4:90909090' % a), st.mem(a, 4).hex(), 'detach:', st.pkt('D'))


def main():
    wd = sys.argv[1]
    if len(sys.argv) > 2 and sys.argv[2] == 'patch':
        keepalive(wd)
        return
    seconds = float(sys.argv[2]) if len(sys.argv) > 2 else 30.0
    t0, s0, k0 = sample(wd)
    time.sleep(seconds)
    t1, s1, k1 = sample(wd)
    guest = (t1 - t0) / 18.2065
    upd = (s1 - s0) & 0xFFFF
    tks = (k1 - k0) & 0xFFFFFFFF
    print('guest time   : %6.2f s' % guest)
    print('timer ticks  : %6d  = %5.1f /s raised' % (tks, tks / guest))
    print('processed    : %6d  = %5.1f game updates/s' % (upd, upd / guest))
    print('skipped      : %5.1f%% of the timer ticks never get handled' % (100.0 * (1 - upd / float(max(1, tks)))))
    print('update period: %5.1f ms  (one 70 Hz video frame = 14.3 ms)' % (1000.0 * guest / max(1, upd)))


if __name__ == '__main__':
    main()
