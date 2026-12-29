# Heavy Combat v1.03 — reverse-engineering report

**Target:** `HvyCom95/HC.EXE` — 532,682-byte 16-bit DOS MZ executable.
**Title:** "HEAVY COMBAT V 1.03 — CREATED BY SCOTT BIAS — COPYRIGHT 1997" (Huntington, WV; shareware, $9.95).
**Method:** static analysis (Ghidra 12.2 headless, custom capstone tooling), dynamic analysis (QEMU + FreeDOS, gdb stub), and compiling test programs with the real MoonRock compiler v0.50 to match code generation.
**Companion files:** `HC_RECONSTRUCTED.MOO` (readable source reconstruction), `annotated/HC_annotated.lst` (full annotated disassembly, the ground truth for everything below), `export/` (decoded assets), `screenshots/`.

---

## 1. Summary

| Question | Answer |
|---|---|
| Written in? | **MoonRock** — a BASIC-like compiled language by Rowan Crowe (Australia, 1994–98). MoonRock translates source to **MASM/TASM assembly**, which is then assembled and linked. |
| Compiler switches | An older MoonRock release using `/3` (80386 code), `/E` (EXE output) and `/F` (far-call model: `push cs` + near `call`, `retf`). v0.50 no longer offers `/F`, so the game was built with an earlier release (mid-1990s). |
| Sound | **DiamondWare Sound Toolkit (STK) 2.20** ("Copyright 1994-95 DiamondWare, Ltd." — Erik Lorenzen, Keith Weiner, Dave Ziegler), linked from `DWS.LIB`. Digitised 8-bit mono samples in DiamondWare's `.DWD` format. |
| Graphics | VGA **mode 13h** (320×200×256), double-buffered, with everything hand-written in inline assembly: PCX decoder, RLE sprite decoder, palette, scrolling, vertical-retrace sync. No graphics library. |
| Size / structure | ~28 KB of game code in 225 routines; ~19 KB of DiamondWare code; ~530 KB of data segments holding screens, sprites and sounds. |
| Assets | 9 PCX screens, 30 sprite files (custom RLE), 20 `.DWD` sounds plus 2 sound banks containing 13 more (33 sounds). |
| Game | Fixed-screen shooter: your soldier is in the bottom trench, enemies appear along the top sandbag wall. 3 lives (6 in the demo), knife + guns, weapon unlocks at 10/20/30 kills, 4 save slots, attract-mode demo, shareware registration. |
| Speed | CPU-bound up to a hard cap of 72.8 updates/s (the Sound Toolkit timer): measured 10–73 updates/s from 386SX- to Pentium-class CPUs, hence "faster with more cycles" in DOSBox. |

Statements marked *(inferred)* are conclusions rather than directly observed facts. All offsets are image-relative unless a runtime segment is given.

## 2. The package

| File(s) | Role |
|---|---|
| `HC.EXE` | The game. |
| `READ.ME` | Install notes and shareware offer (Scott Bias, 517 Lower Terrace, Huntington WV 25705; SCOTMOCKUP@aol.com; CompuServe 104377,3625). Needs a 386, VGA, 530 KB conventional memory, "must be run from dos". |
| `DWS.LIB` | DiamondWare Sound Toolkit runtime. STK loads its digitised sound drivers from this file at run time, so it must sit next to the EXE. |
| `HCREG.AME` | Registration flag, 2 bytes (`01 01`). Byte 1 = 1 means registered. This copy is flagged as registered. |
| `*.PCX` (9) | Full screens: title/menu (`HCTITLE6`), help slides (`HCOPT`, `HCOPT1`, `HCOPT2`), sound screen (`HCSND`), rank chart (`HCRANK1`), battlefield background (`HCBG5`), order-info nag screens (`PMADD`, `FGADD`). |
| `*.A`, `*.HC` sprites (30) | Custom RLE sprite sheets — player (`SOL.A`), enemies, jeep, effects, menu art, letters and digits. See §7.2. |
| `*.DWD` (20) | Individual digitised sounds. |
| `SND.HC`, `SND3.HC` | Sound *banks*: 6 and 7 `.DWD` files concatenated (played directly from memory). |
| `SGAME1–4.HC` | Save games, 400 bytes each. The four shipped with this copy are named "NEW GAME" with 0 kills. |
| `IAFIX.BAT` | Not part of the original release: a DOSBox launcher (`mount c .\Games\HvyCom95 … hc`) from a later shareware-CD compilation. |

Observations from the file references inside the EXE:

* Every shipped asset name except `HCSWARE.A`, `SB4ESCRN.A`, `DWS.LIB`, `READ.ME` and `IAFIX.BAT` occurs in the EXE's file-name table. `HCSWARE.A` (an early all-text nag screen) and `SB4ESCRN.A` (a wounded-soldier sprite) are **unused leftovers**.
* Strings `hca.a` … `hcz.a` exist in the EXE but no such files ship: an earlier version used **one file per letter**; 1.03 loads a single `hca-z.a`.
* Two routines after the main program are never called: one plays a sound, one **creates `hcenable.a` and writes 0x50D bytes from a buffer to disk** (`056F`). That is a file-save routine for one of the game's own sprite files: most likely the remains of the author's sprite-building tool, compiled in with everything else *(inferred)*. It suggests the `.A` files were produced with the game's own buffers.

## 3. Toolchain identification

### 3.1 MoonRock — evidence

MoonRock was identified by compiling test programs with the real `MRC.EXE` v0.50 ("MoonRock compiler v0.50 [DOS]; Copyright (c) 1994-1998 by Rowan Crowe") in the QEMU VM and comparing the output with the game:

| Fingerprint | MoonRock v0.50 output | HC.EXE |
|---|---|---|
| SUB call | `push cs` / `call near`, procedure ends `retf` | identical (older `/F` model) |
| Prologue/epilogue | pushes every register it uses, in a fixed order, pops them at the end | identical |
| `if` statement | `cmp` + conditional jump on a flat `ds:[variable]` | identical |
| `for` loop | `mov cx,n` … `loop` | identical |
| Stack | separate `_stack` segment, `db 2048 dup (?)` | 2048-byte stack at SS:0x0800 |
| String constants | `dw len` + text in their own area, loaded with `mov dx, offset` | identical layout |
| Array indexing | add-loop (`mov bp,0` … `add bp,2` … `dec al`) | identical |

Other 1990s BASICs (QuickBASIC, PowerBASIC) emit runtime-library calls (B$x routines) and stack frames; HC.EXE has neither — every byte of file, video, keyboard and timer access is a BIOS/DOS interrupt or port access written as **inline assembly** (`@` lines in MoonRock source).

### 3.2 DiamondWare Sound Toolkit — evidence

* `DWS.LIB` is an OMF object library whose member is `dwsIIII.asm`.
* The EXE contains "STK 2.20 Copyright 1994-95 DiamondWare, Ltd." and the `.DWD` signature `DiamondWare Digitized`.
* The game calls eight STK entry points (Appendix C): hardware detection, auto-detect, volume, play/stop sample, and the STK multimedia timer.

### 3.3 Reconstructed build pipeline

```
HC.BAS ──MRC.EXE  /3 /E /F──► HC.ASM ──MASM or TASM──► HC.OBJS ──LINK──► HC.EXE
                                                       + DWS.LIB (STK 2.20)
```

The MZ header shows a 4 KB DOS stub/header area, `SS != DS`, `SP = 0x0800` and 133 paragraphs of extra allocation. The game is a single flat EXE with no overlays: all ~530 KB of assets are loaded from disk at start-up into far segments (hence the 530 KB conventional-memory requirement).

## 4. Executable and memory layout

Segments as they appear in the file (paragraph values; add the DOS load segment at run time):

| Image offset | Segment | Size | Contents |
|---|---|---|---|
| 0x0000 | code | 0x6F46 (28 KB) | game code: 225 routines, MAIN at 0x0000 |
| 0x06F4 | STK code/data | to 0x0BAE | DiamondWare toolkit |
| 0x0BAE | **DATA** | 64 KB | arena + all global variables (see below) |
| 0x1B6C | **WORLD** | 64 KB | enemy sprite files + enemy state |
| 0x2AE2 | **SPR** | 64 KB | player sprite file (`sol.a`) + player state |
| 0x35C5 | **SCRATCH** | 64,000 | decoded background picture (the clean copy) |
| 0x4565 | **BACKBUF** | 64,000 | the frame being composed |
| 0x5505 / 0x638D / 0x7360 / 0x7CE0 | **SND1–SND4** | ~59 KB each | sound data / play records / on-demand sound scratch |
| 0x8111 | stack | 2048 | SS:SP = 0x800 |

**DATA** is used as a 64 KB arena addressed by constant offsets:

| Offset | Contents |
|---|---|
| 0x0000 | file just loaded: `hcbg5.pcx` (41 KB) — decoded for the background, palette taken from its last 768 bytes |
| 0x878C | menu art (`hcgmenu.a`) |
| 0xA410 | sprite buffer: `gexpl1.a`, then `gexpl2.a`, `num.hc` (digit frames for the score) |
| 0xF230 | file buffer: `snum.hc`, `hca-z.a` (alphabet), saved-game files |
| 0xF816–0xF972 | file-name strings (`hcbg5.pcx` … `hcz.a`) |
| 0xF978 | 26 keyboard scan codes for A–Z (name editor) |
| 0xF992 | `slot_names`: 4 × 23 bytes, each byte = letter index (1 = A … 26 = Z, 0 = space) |
| 0xF9EE | `name_buf`: the 23-byte name being edited |
| 0xFA05–0xFA60 | menu / animation state variables |
| 0xFA61 | `letter_off`: 26 words, offset of each letter's glyph inside the alphabet file |
| 0xFA95 / 0xFAA9 | `small_digit_off` / `digit_off`: 10 words each, digit frame offsets in `snum.hc` / `num.hc` |
| 0xFAD1–0xFBDF | registration strings, 2-byte registration buffer, the hard-coded code `229091` |

**WORLD**: `enm.a`, `erad.a`, `jkilbzk4.a`, `jlbzk4.a`, `bombfal.a`, `jetshad2.a`, `hcgover1.a` are loaded at 0x8728 (or 0) as needed; enemy file names at 0xF488; enemy-type and AI tables at 0xF4EF–0xF74A; enemy state variables 0xF4ED–0xF74A.

**SPR**: `sol.a` (player, 42 KB, 80 frames of 90×60) at 0x0000; `hcenable.a` (weapon banners) at 0xA7F8; player file names at 0xAD0C; player state 0xAD3E–0xAE2E.

The order of the segments in the EXE is exactly the declaration order of the `dim far` arrays in the source: DATA (near data), WORLD, SPR, SCRATCH, BACKBUF, SND1–4 — *(inferred from MoonRock's one-segment-per-far-array layout)*.

## 5. Runtime architecture

### 5.1 Start-up sequence (MAIN, 0x0000–0x02C2)

1. Load everything: `snd.hc` → SND1:0x5DC; `mslexp.dwd`, `chpblade.dwd`, `bzkfire.dwd` → SND2; `snd3.hc` → SND3; the four `sgame*.hc` → file buffer, copying the 23-byte names to `slot_names`; `snum.hc`, `hcbg5.pcx` → DATA; `gexpl1.a`/`gexpl2.a` → sprite buffer; `enm.a` → WORLD; `sol.a` and `hcenable.a` → SPR.
2. Sound initialisation: `dwsCheckHardware`, `dwsAutoDetect`, `dwsdSetVolume(190)`, `stkTimerInit(2)`.
3. Registration check (§6.7).
4. `set_mode13h`, `set_palette`, then the main loop.

### 5.2 Main loop (0x02C3–0x0559)

```
main_loop:
    mode 13h, palette, demo_flag = 1
    main_menu                         ' NEW GAME / HELP / SOUND / DEMO / ABOUT / EXIT
    if quit_flag then exit to DOS
    new_game_init                     ' reset every variable (0x103B, ~160 stores)
    if demo_flag = 0 then pick_enemy_level : lives = 6
    load hcbg5.pcx, decode to SCRATCH, init_player
game_loop:
    select case game_mode
      0  play            : read_input (runs timer ticks); handle keys (or demo AI keys)
      1  score screen    : tick, redraw, wait for a key → main_loop
      2  score roll-up   : tick (roll_score_up + hit flash)
      3  "GAME OVER" anim: tick (game_over_anim)
    end select
    goto game_loop
```

`game_mode` is the top-level state: 0 = playing, 1 = final score screen, 2 = score roll-up, 3 = game-over animation.

### 5.3 Timing model — and why the game speed depends on the CPU

**The timer.** `stkTimerInit(2)` (Sound Toolkit routine at 0866:009C) reprograms the PC's interval timer (PIT channel 0) with divisor 16384 and hooks INT 8. The handler increments a 32-bit counter and chains to the BIOS every fourth interrupt so the DOS clock stays correct. The counter therefore advances at 1 193 182 / 16 384 = **72.8 ticks per second**, four times the normal DOS rate. (The toolkit's rate table: 0/1/2/3 → divisors 65536/32768/16384/8192 → 18.2/36.4/72.8/145.7 Hz.)

**How the game uses it.** None of the game's own code runs in the interrupt handler. The main loop polls the counter as fast as it can:

```
sub read_input                      ' 0x661E
  t = stkTimerRead()                ' low word of the 32-bit counter
  if t <> last_timer then
    last_timer = t                  ' every tick that arrived meanwhile is dropped
    timer_tick()                    ' one world update + one frame
  endif
end sub
```

`timer_tick` (0x688C, the largest routine, 1.7 KB) restores the background (64 KB copy), decodes and blits every visible sprite pixel by pixel, waits for the start of vertical retrace and copies the finished frame to the VGA (another 64 KB). That is a fixed amount of work per update, so

    updates per second  =  min(72.8,  1000 / milliseconds for one update)

On any machine where one update takes longer than 13.7 ms the game simply runs slower: ticks are skipped, and since every timer in the game (enemy "think" counters, animation speeds, scrolling effects) counts *processed* ticks, the whole game slows down with the CPU. **The game is CPU-speed dependent below a hard ceiling of 72.8 updates/s** — which is why it gets faster the more cycles DOSBox is given. The README's "386 or better" means the slowest machines ran the game at a fraction of the pace of faster ones *(which machine the author tuned on is unknown)*.

**Measured.** QEMU was run with `-icount shift=N` (one guest instruction takes 2^N ns of virtual time, i.e. a deterministic CPU speed) and the game's own per-update counter (`scroll_flags`, DATA:0xFA45) was sampled against the DOS clock (`analysis/tickrate.py`, attract demo):

| Emulated CPU | Instructions/s | Roughly comparable to | Game updates/s | Time per update | Timer ticks dropped |
|---|---|---|---|---|---|
| shift=3 | 125 M | Pentium 100 and up | 72.9 | 13.7 ms | 0 % |
| shift=5 | 31 M | 486DX2-66 | 63.7 | 15.7 ms | 12 % |
| shift=6 | 15.6 M | 486SX-33 / 486DX-33 | 41.8 | 24.0 ms | 43 % |
| shift=7 | 7.8 M | 386DX-40 | 20.0 | 50 ms | 73 % |
| shift=8 | 3.9 M | 386SX-20 | 10.3 | 97 ms | 86 % |

The timer itself measured 72.8 ticks/s in every run. The "comparable to" column maps instruction rates to period machines by typical instructions-per-second figures, and QEMU does not emulate the slow VGA memory of real cards (which made the 64 KB frame copies cost more), so real machines of each class were, if anything, slower than this. DOSBox's `cycles` value is roughly instructions per millisecond, so the rows correspond to `cycles=fixed` in the region of 125000 / 31250 / 15600 / 7800 / 3900 — treat that as a starting point for tuning, not a calibration.

The attract demo was kept alive for these runs by patching the running VM (never the file) so lives never reach 0.

### 5.4 Rendering pipeline

| Step | Routine | What it does |
|---|---|---|
| decode a screen | `pcx_to_scratch` (0x657A) / `pcx_to_vga` (0x65C3) | 320×200×256 PCX RLE decoder written in asm: byte ≤ 0xBF literal, otherwise count = byte − 0xC0. Starts at file offset 0x80 (128-byte PCX header). |
| start a frame | `copy_bg_to_backbuf` (0x6467) | `rep movsd` 16,000 dwords SCRATCH → BACKBUF |
| draw sprites | `blit50_to_backbuf`, `blit90…`, `blit150…` etc. | RLE sprite decoders (§7.2), one copy per sprite size |
| show | `wait_vretrace` (0x660C) then `show_backbuffer` (0x6445) | poll port 3DAh bit 3, then `rep movsd` BACKBUF → A000 |
| palette | `set_palette` (0x651F) | 256 × RGB from the last 768 bytes of `hcbg5.pcx`, each component >> 2, via ports 3C8h/3C9h; `vga_palette_enable` writes 0xFF to 3C6h |
| effects | `scroll_v` (0x6674), `scroll_h_small` (0x6716), `flash_white` (0x6767) | byte-by-byte copies on the VGA (every 8th/16th tick → one 320- or 640-byte step) and a white fill of the back buffer |
| clear | `clear_vga`, `clear_backbuffer` (0x6492/0x64AD) | word loop to 0xFA00 |

Menus and slides are drawn straight to VGA; gameplay uses the two buffers.

### 5.5 Input

* Keys: BIOS `int 16h` (AH=0 wait, AH=1 check); `flush_keys` drains the queue.
* CTRL and ALT: the BIOS shift-flag byte at 0x40:0x17 (bit 2 = CTRL, bit 3 = ALT), read every play-loop iteration into `key_ctrl`/`key_alt` *(this is the documented MoonRock idiom for modifier keys — the program never installs a keyboard handler)*.
* `demo_key` holds the scan code the game acts on: a real key, or the value the demo AI injects.

The in-game help screen documents the controls: CTRL fire, ↓ get down, ←/→ move aim (standing); ALT change weapon, ↑ get up, ←/→ move (down); P pause, ESC menu.

## 6. Gameplay systems

### 6.1 Player

* State (`SPR` segment): `player_x` (starts 125), `standing`, `dead`, `busy` (death animation running), `current_weapon` (0–5), `lives`, `weapon1..5_state` (ammo/availability).
* Sprite selection is by position, not by animation: `player_sprite_by_pos` picks one of the 80 frames of `sol.a` from (`standing`, `current_weapon`, aim direction).
* Movement: `player_walk_left/right` shift `player_x` and `knife_x` while down; `aim_left/right` shift the aim point while standing; `player_stand`/`player_duck` switch posture (standing sets `knife_x = player_x + 30`).
* Getting hit: `player_hit`, `player_hit_by_mg/jet/bomb/radio/jeep`, `player_duck_hit`; `player_dies` → `player_death_anim` → `lives = lives - 1`; at 0 → `game_over_start`.
* Weapon switching (ALT, only while down and not busy): `current_weapon = (current_weapon + 1) mod 6`; `skip_locked_weapon` then replaces a still-locked weapon (2/3/4 before 10/20/30 kills) by weapon 5, and a 12-tick lock-out prevents double switches.

### 6.2 Weapons

| # | Weapon | How it appears |
|---|---|---|
| 0 | knife | always available; thrown in an arc (`knife_throw_anim`), infinite |
| 1 | machine gun | `mg_bullet_anim`, ammo counter shown in the HUD (`weapon_ammo`) |
| 2, 3, 4 | grenade, missile, bazooka | locked until 10 / 20 / 30 kills (`skip_locked_weapon`); `check_weapon_unlock` announces each with a 150-tick banner (`hcenable.a`: "GRENADES ENABLED", "MISSILES ENABLED", "BAZOOKA ENABLED") |
| 5 | fallback slot | what the selector lands on when the next weapon is still locked (exact meaning not determined) |

`new_game_init` sets `weapon1_state = 70`, the others to 4, 4, 2, 4; in the demo (and the unregistered game) weapons 3–5 are zeroed. The help text explains the resupply loop: "when all of your weapons are empty use the radio to call the chopper. The chopper drops an ammo pack with full weapons reload and an extra soldier." — this is the `radio_call_airstrike` / `check_resupply` chain (`check_resupply` re-picks the enemy level when kills reach 10).

### 6.3 Enemies and AI

Three enemy kinds, chosen by `pick_enemy_level` from 16-entry tables indexed by kill count:

| Kills | Table | Enemy types |
|---|---|---|
| 0–19 | `WORLD:F4EF` | always type 4 — **radio operator** (`erad.a`: dark glasses, 42 frames, 9 hits to kill, appears at a random x) |
| 20–29 | `WORLD:F4FF` | 2, 3, 4 alternating — **jeeps** join in |
| 30+ | `WORLD:F50F` | 0, 1, 2, 3, 4 — **red-shirted soldiers** (`sbmrl.hc`/`sbmrr.hc`, 13 frames each, left/right facing) as well |

In the demo the 30+ table is always used (so the demo shows everything); in an unregistered copy the index is `kills and 15`, capping the variety. A repeat of the previous type is replaced by the next table entry.

| Type | Routine | Notes |
|---|---|---|
| 0, 1 | `spawn_soldier` (0x2117) | red-shirted soldier behind the sandbag wall (`sbmrl.hc`/`sbmrr.hc`), position raised by 0x500 per difficulty level; sounds `sbmrwarn`, `sbmrfoot` |
| 2, 3 | `spawn_jeep` (0x2D76) | drives across the top wall with a gunner and a driver; 2000 points for the jeep, 500 gunner, 1000 driver; `jeep_calc_clip`/`blit_jeep_clipped` slide it in from off-screen |
| 4 | `spawn_radio` (0x28E9) | radio operator (`erad.a`): calls in air strikes / the chopper (`radio_call_airstrike`, `enemy_start_airstrike`) |

`enm.a` (72 frames, loaded at start-up into WORLD:0) is the general-purpose enemy pose set — aiming, ducking, throwing, radio call, falling, lying dead — used by the shared action animations (`enemy_animate`, `blit_radio_clip`, `enemy_*_anim`) *(inferred)*. |

**Per-tick AI** (in `timer_tick`): difficulty `kills_this_round` = 3 → 0 at 6 / 26 / 51 kills. When the enemy is idle, a random entry from an 8-entry action table is picked (avoiding a repeat):

| Kills | Actions (0 knife-throw, 1 MG, 2 grenade, 3 radio/chopper, 4 flare) | Think delay |
|---|---|---|
| < 10 | 0 1 2 0 1 2 0 2 | 10 2 2 10 2 2 10 2 |
| < 20 | 0 1 2 3 0 1 2 3 | 10 2 2 2 10 2 2 2 |
| ≥ 20 | 0 1 2 3 4 3 2 1 | 10 2 2 2 2 2 2 2 |

`enemy_choose_action` (0x522D) sets up the animation speeds/sprites for the chosen action; `enemy_decide_move` (0x4B94) decides horizontal movement from a ring buffer of the last four x positions: if the enemy has been at the right edge for four ticks it moves left for 35 ticks, likewise for the left edge, otherwise a random direction from `F726` and duration from `F704` (5–36 ticks), with hard clamps at x ≥ 145 / x ≤ 20. Each enemy kind has its own family of routines (`soldier_*`, `radio_*`, `jeep_*`, `jet_*`, `bomb_*`), each a small state machine driven by `*_anim_cnt` counters.

Jets: `jet_update` flies a shadow (`jetshad2.a`) across and drops a bomb (`bombfal.a`, `bombfal1.dwd` whistle, `bombexp.dwd`), `bomb_fall_player_test`/`bomb_hit_player` handle the hit.

### 6.4 Scoring, ranks, game over

* 100 points per kill plus jeep bonuses; HUD digits are drawn from `snum.hc` with **repeated subtraction** instead of division (`draw_kill_counter`, `draw_score`).
* Weapon unlocks at 10 / 20 / 30 kills (§6.2).
* On the last life: `game_over_start` (0x1B29) → `game_mode = 3`, `game_over_anim` (0x1BB0) spells **G-A-M-E-O-V-E-R** one 50×33 sprite per step from `hcgover1.a` with a `gover2.dwd` beep per letter, then `endcnt.dwd`, then a 75-tick vertical scroll, then `game_mode = 2`: `roll_score_up` counts the score up 100 per kill with a beep every 7 ticks and `kills` down to 0, then loads `hcrank1.pcx` (rank chart) and `deadcnt3.dwd` → `game_mode = 1`.
* The final screen (`12_rank_chart_game_over.png`) shows the rank chart from `hcrank1.pcx`: MERCENARY, GOOD MARINE, PLATOON LEADER, GREEN BERET, SPECIAL FORCES. The highlight bar is part of the picture — the game only draws the score digits over it; it never moves the bar.

### 6.5 Save / load (ESC menu → LOAD GAME / SAVE GAME)

* Four slots, `sgame1..4.hc`, 400 bytes: 23-byte **name as letter indices** (1–26, 0 = space), then 68 words of `SPR` state from 0xADA8, 62 words of `WORLD` state from 0xF61C, 29 words of `DATA` state from 0xFA1C, then the enemy block for the current enemy type.
* The slot screen draws `hclsots.a`/`hcsslots.a` (LOAD GAME / SAVE GAME art) at 0x43D6 and the names with `draw_slot_names`: each letter's glyph offset comes from `letter_off[c-1]` and is blitted 50×10 at a 6-pixel pitch from the alphabet loaded at DATA:0xF230 (`hca-z.a`, 26 glyphs).
* Saving opens the **name editor**: cursor = blinking 5-pixel bar (`draw_name_cursor`, white/gold every 0xC8 delay units), letters typed via the scan-code table at 0xF978, Backspace and Space move/erase, Enter writes the file. The default name is "NEW GAME".
* Loading restores the word blocks and jumps straight back into play.

### 6.6 Demo mode (attract)

`demo_flag = 0` selects the demo from the menu (6 lives, all enemy types). Inside `timer_tick`, a 5-phase script drives `demo_key`:

| Phase | Action |
|---|---|
| 0 | stand up (`demo_key` = Up) and start `demo_enemy_walk` → phase 1 |
| 1 | wait until `AE1C` (enemy in the sights); then a 40-tick timer and CTRL pressed (`key_ctrl = 4` = fire) → phase 2 |
| 2 | duck (`demo_key` = Down) for 40 ticks → phase 3 |
| 3 | pick a random direction (Left/Right), set step counter = 10 → phase 4 |
| 4 | walk in that direction for 4 ticks per step until the counter reaches 0 → phase 0 |

Only ESC is honoured in the demo: it returns to the main menu (after the nag screens if unregistered); all other keys are ignored.

### 6.7 Registration

```
loadfile "hcreg.ame" -> reg_buffer
if reg_buffer[1] = 1 then registered = 1 else (text mode 3):
    "please enter your registration number now or press the ESC key to bypass registration"
    read up to 6 characters
    if input = "229091" then create "hcreg.ame", write 2 bytes (01 01), registered = 1, "Thanks for registering !!!"
    else "Sorry, that is an incorect registration number!"
```

Unregistered: the order-info slides `pmadd.pcx`/`fgadd.pcx` are shown whenever the game returns to the menu (`show_nag_screens`), enemy variety is capped at `kills and 15`, and weapons 3–5 are zeroed. `hcsware.a`/`hcswmsg.a` ("TO GET THE FULL VERSION … MACHINE GUN, JEEPS, SUICIDE BOMBERS, MORE WEAPONS INCLUDING GRENADES, MISSILES AND BAZOOKAS. PLEASE SEE THE FILE HCWORD.TXT") is the older in-game nag. The check is a plain string compare — trivially bypassed, as this copy shows.

### 6.8 Sound

* 33 calls to `dwsdPlaySample`, 4 to `dwsdSetVolume`, 1 to `dwsdStopSample`; every sound has its own tiny wrapper `snd_*`.
* Two ways to play: **banks** kept in memory (`snd.hc` → SND1, `snd3.hc` → SND3; also `mslexp.dwd`, `chpblade.dwd`, `bzkfire.dwd` loaded at start) and **on-demand** files loaded from disk right before playing (`snd_load_*`, `snd_play_airsprt`, the menu beep): `loadfile xxx.dwd -> SND2:0x878C`, set a parameter word, play.
* The play record passed to STK: far pointer to the sample, a word the wrapper increments before each play, a parameter word (2 for on-demand sounds), a word ≤ 9, and the handle STK writes back. (Field names are empirical; STK's headers were not available.)
* Volume: `dwsdSetVolume(190)` at start; the SOUND screen changes it in steps of 2 (not below 23, not above 253) and ENTER plays a test sound.
* The Sound Blaster is configured through the standard `BLASTER` environment variable (STK reads it), e.g. `SET BLASTER=A220 I7 D1 H5`.

## 7. Asset formats

### 7.1 PCX screens

Standard 320×200, 8-bit PCX with RLE. The decoder reads from offset 0x80 and stops at 64,000 pixels; the palette is taken from the file tail.

### 7.2 Sprites (`.A`, `.HC`)

A sprite file is a byte stream of frames compressed with a 3-token RLE:

| Token | Meaning |
|---|---|
| `00`–`FD` | one literal pixel (palette index) |
| `FF` | one transparent pixel |
| `FE cnt val` | `cnt` pixels of `val` (`val = FF` → `cnt` transparent) |

* Files beginning with a run token have **no header**; the others start with a 2-byte **width, height** header that the game skips (`loadfile` seek = 2).
* A frame ends exactly when width × height pixels have been produced; the rest of a run crossing the boundary is discarded (that is how the game's blitters work). Frame sizes: 50×10 letters, 50×20 and 50×33 digits/HUD, 85×33 weapon banners, 90×60 soldiers, 150×33 pause, 150×100 everything big.
* Frames per file (decoded in `export/sprites/`, offsets in `export/sprites/INDEX.txt`): `sol.a` 80, `enm.a` 72, `erad.a` 42, `jeepr/jeepl.hc` 18 each, `sbmrl/sbmrr.hc` 13, `gexpl1/2.a` 4 each, `hcgover1.a` 8, `jkilbzk4/jlbzk4.a` 8, `num/snum.hc` 10, `hca-z.a` 26.
* Colour 0 is a real colour (black); transparency is only carried by the `FF` tokens.

### 7.3 Sounds (`.DWD`, `SND.HC`)

54-byte header: signature `DiamondWare Digitized\n\0\x1a`, version word (1), 32-bit stamp, **sample rate word at +32** (20833 / 21276 / 22222 Hz), 1 channel, 8 bits, a word at +36 (9–127, meaning unknown), length dword at +38 (twice), 64, header size 54. Data: signed 8-bit mono PCM. `SND.HC` / `SND3.HC` are several `.DWD` files concatenated; the EXE holds one play record per sound. All 33 sounds were converted to WAV in `export/sound/` (0.09–1.3 s each: weapons, explosions, helicopter, jet, jeep, voice acknowledgements).

### 7.4 Save games

See §6.5. `export/saved_games.txt` dumps the shipped saves.

### 7.5 `HCREG.AME`

2 bytes; byte 1 = 1 → registered.

## 8. How the author worked (observations from the code)

* **Copy-paste state machines.** Every animation/enemy has its own group of six variables (`flag, base, pos, speed, speed2, speed3`) and its own routine; the same blit loop is pasted into about 30 routines (one per sprite size and clipping variant) (50×10, 50×20, 50×33, 60×33, 85×33, 90×60, 150×100). Menus are four near-identical loops (`main_menu`, `in_game_menu`, `load_game_screen`, `save_game_screen`).
* **Assembly for speed where it mattered.** All blitting, the PCX decoder, the vertical-retrace wait, palette and port access are `@` inline asm; game logic is plain MoonRock.
* **Busy-wait delays.** `delay` is a 65535-iteration `dec ax` loop repeated `dl` times — CPU-speed dependent (fine on a 386/486, too fast on later machines). It is used for menu transitions and the cursor blink.
* **Pacing by polling.** The game never sleeps until a tick: it polls the tick counter and drops every tick that arrives while it is busy drawing (§5.3), so the pacing is "as fast as the machine can draw, capped at 72.8 Hz".
* **Crude randomness.** `random_bx` = DOS time (seconds + hundredths) + the value of VGA port 3DAh + a leftover enemy variable; callers mask it (`and bx, 0xE`, `and bx, 0x8F` …).
* **Division avoided.** Digits are extracted by repeated subtraction; array indexing is an add-loop (a MoonRock trait).
* **Iterated design.** Per-letter sprite files → one alphabet file; text nag → PCX nag screens; separate `hcgenabl/hcmenabl/hcbenabl.a` banners → combined `hcenable.a`; dev tooling left in the binary.
* Small typos in the UI text ("incorect", "COMANDS", "recieve").

## 9. Deliverables and how to reproduce

Everything lives in `analysis/` (the game folder itself was not modified; the VM uses a copy):

| Path | What |
|---|---|
| `REPORT.md` | this report |
| `HC_RECONSTRUCTED.MOO` | readable source reconstruction (2,600 lines): DEF section with all far arrays/globals, the complete main program with the registration check, and 69 routines reconstructed in MoonRock syntax with the original inline assembly (helpers, blitter, menus, save/load, HUD, set-up, enemy AI, weapons, sound wrappers, the per-tick world update); the remaining routines are indexed with one-line descriptions |
| `annotated/HC_annotated.lst` | complete annotated disassembly of the game code with the call graph (the ground truth — every statement in this report can be checked here) |
| `funcs/*.asm`, `functions.txt`, `disasm_linear.txt`, `vars.txt`, `callgraph.txt` | raw per-routine disassembly, linear disassembly, variable/call graphs |
| `ghidra_proj/HC.gpr`, `ghidra_decomp.c`, `ghidra_listing.txt`, `ghidra_info.txt` | Ghidra project and dumps (x86:LE:16:Real Mode, base 0x1000) |
| `export/pcx`, `export/sound`, `export/sprites`, `export/saved_games.txt` | decoded assets: PNG screens, 33 WAV files, 30 PNG sprite sheets (+ `INDEX.txt` with frame offsets) |
| `screenshots/` | the game running in QEMU: menus, help, demo, gameplay, save/load, game over |
| tools | `mz.py` (MZ loader + capstone disassembler), `linear.py`, `functions.py`, `analyze.py`, `symbols.py` (all names), `ann.py` (annotated view of one routine), `gen_listing.py`, `export_assets.py`, `fatimg.py` (pure-Python FAT images), `vm.py` (QEMU monitor driver), `gdbstub.py` (real-mode debugging through QEMU's gdb stub), `tickrate.py` (game update rate versus emulated CPU speed), `ghidra_scripts/*.java` |

Reproduce:

```
cd analysis
python3 -I linear.py                    # disasm_linear.txt: linear sweep over the load module
python3 -I functions.py                 # funcs/*.asm + functions.txt: recursive-descent routine discovery
python3 -I analyze.py                   # vars.txt, callgraph.txt
python3 -I gen_listing.py               # annotated listing from funcs/*.asm + symbols.py
python3 -I export_assets.py             # decode PCX / sprites / sounds / saves into export/
python3 -I ann.py 17BF 1ABB             # annotated view of selected routines (COMPACT=1 drops prologues)
python3 -I mz.py 0 85f 60               # raw disassembly: segment offset count
# Ghidra (headless):
JAVA_HOME=/opt/java/temurin/current GHIDRA_HEADLESS_MAXMEM=3G <ghidra>/support/analyzeHeadless \
    analysis/ghidra_proj HC -process HC.EXE -noanalysis -scriptPath analysis/ghidra_scripts -postScript DumpDecomp.java
# run the game: build a FAT image with fatimg.py (FreeDOS + HIMEMX + GO.BAT "SET BLASTER=A220 I7 D1 H5" + hc),
# boot it with vm.py start <dir> -audiodev none,id=ad0 -device sb16,audiodev=ad0 [-gdb tcp:127.0.0.1:1234]
```

The game needs ~530 KB conventional memory: in the VM this required `HIMEMX.EXE` and `DOS=HIGH,UMB`.

The tools expect the game files in `HvyCom95/` next to the `analysis/` folder. Python needs `capstone` (disassembly) and `Pillow` (asset export).

Not in the git repository, because they are regenerable with the commands above or are bulky machine-generated output: `ghidra_proj/`, `ghidra_listing.txt`, `disasm_linear.txt`, `export/pcx`, `export/sound`, `export/sprites`. The game files themselves (`HvyCom95/`) are not redistributed either; see the top-level `README.md`.

## 10. Open questions

* **Exact compiler version.** MoonRock, certainly; the release is older than v0.50 because `/F` was still available. The binary carries no version string.
* **Original identifiers** are lost; all names in the listing and the reconstruction are descriptive guesses. The variable *layout* (groups of seven per animation) is real.
* **STK play-record fields** and the `.DWD` word at +36 are described empirically.
* **Weapon slot 5** and the exact meaning of `weapon1..5_state` (ammo counts vs. availability flags) are not fully determined.
* **The "intended" speed.** The tick rate is known (72.8 Hz, measured) but not the machine the author tuned the gameplay on, so the update rate he saw is unknown; the measurements in §5.3 cover 386SX- to Pentium-class CPUs. Real VGA wait states are not modelled.
* **Registered vs. full version.** This copy is flagged registered. Everything "extra" (weapons, enemy variety, nag screens) is gated only by the `registered` byte and the kill count; no separate full-version data files are present (the `hc*.a` files referenced by the nag text, e.g. extra enemies, are not in this package).

---

## Appendix A: Routine map (225 routines, code segment)

Generated from `symbols.py`. `sub_xxxx` = not reached by any call (or purpose unknown); addresses are code-segment offsets as in `annotated/HC_annotated.lst`.

| Offset | Size | Name |
|---|---|---|
| 0000 | 1391 | `MAIN` |
| 0597 | 34 | `menu_arrow_pos` |
| 05B9 | 371 | `in_game_menu` |
| 072C | 31 | `load_small_digits` |
| 074B | 33 | `load_alphabet` |
| 076C | 70 | `draw_name_cursor` |
| 07B2 | 32 | `set_name_row` |
| 07D2 | 141 | `blit_letter` |
| 085F | 107 | `draw_slot_names` |
| 08CA | 966 | `save_game_screen` |
| 0C90 | 939 | `load_game_screen` |
| 103B | 791 | `new_game_init` |
| 1352 | 152 | `show_nag_screens` |
| 13EA | 143 | `draw_about_art` |
| 1479 | 143 | `draw_gamemenu_bg` |
| 1508 | 145 | `draw_menu_arrow` |
| 1599 | 143 | `draw_slots_bg` |
| 1628 | 156 | `draw_about_small` |
| 16C4 | 15 | `flush_keys` |
| 16D3 | 236 | `order_info_slides` |
| 17BF | 764 | `main_menu` |
| 1ABB | 110 | `highlight_menu_item` |
| 1B29 | 135 | `game_over_start` |
| 1BB0 | 178 | `game_over_anim` |
| 1C62 | 145 | `blit_intro_sprite` |
| 1CF3 | 91 | `update_hit_flash` |
| 1D4E | 63 | `draw_hit_flash` |
| 1D8D | 147 | `blit_hud_digit` |
| 1E20 | 259 | `show_score_digits` |
| 1F23 | 293 | `roll_score_up` |
| 2048 | 207 | `pick_enemy_level` |
| 2117 | 95 | `spawn_soldier` |
| 2176 | 120 | `soldier_load_sprites` |
| 21EE | 136 | `soldier_animate` |
| 2276 | 191 | `soldier_move` |
| 2335 | 78 | `soldier_start_dying` |
| 2383 | 116 | `soldier_death_anim` |
| 23F7 | 87 | `soldier_hit_test` |
| 244E | 175 | `blit_soldier` |
| 24FD | 29 | `jet_load_sprites` |
| 251A | 39 | `spawn_jet` |
| 2541 | 117 | `jet_update` |
| 25B6 | 31 | `jet_calc_pos` |
| 25D5 | 67 | `jet_draw` |
| 2618 | 29 | `bomb_load_sprites` |
| 2635 | 127 | `spawn_bomb` |
| 26B4 | 104 | `bomb_update` |
| 271C | 57 | `bomb_fall` |
| 2755 | 78 | `bomb_impact_setup` |
| 27A3 | 91 | `bomb_hit_test_player` |
| 27FE | 170 | `bomb_explosion_anim` |
| 28A8 | 65 | `radio_load_sprites` |
| 28E9 | 119 | `spawn_radio` |
| 2960 | 227 | `radio_animate` |
| 2A43 | 67 | `radio_hit_mg` |
| 2A86 | 67 | `radio_hit_knife` |
| 2AC9 | 67 | `radio_hit_grenade` |
| 2B0C | 74 | `radio_kill` |
| 2B56 | 65 | `radio_hit_head` |
| 2B97 | 74 | `radio_kill_head` |
| 2BE1 | 51 | `radio_hit_bazooka` |
| 2C14 | 80 | `radio_kill_bazooka` |
| 2C64 | 134 | `blit_radio` |
| 2CEA | 140 | `jeep_load_sprites` |
| 2D76 | 213 | `spawn_jeep` |
| 2E4B | 166 | `jeep_gunner_animate` |
| 2EF1 | 199 | `jeep_gunner_shoot` |
| 2FB8 | 242 | `jeep_draw` |
| 30AA | 84 | `jeep_hit_mg` |
| 30FE | 81 | `jeep_hit_knife` |
| 314F | 67 | `jeep_hit_driver` |
| 3192 | 119 | `jeep_kill` |
| 3209 | 76 | `jeep_gunner_kill` |
| 3255 | 70 | `jeep_driver_kill` |
| 329B | 87 | `mg_fire` |
| 32F2 | 109 | `jeep_calc_clip` |
| 335F | 168 | `jeep_move` |
| 3407 | 38 | `jeep_calc_screen_pos` |
| 342D | 118 | `jeep_hit_player_test` |
| 34A3 | 190 | `blit_jeep_clipped` |
| 3561 | 157 | `blit_jeep_part` |
| 35FE | 137 | `blit_gunner` |
| 3687 | 56 | `init_player` |
| 36BF | 88 | `player_hit` |
| 3717 | 69 | `player_hit2` |
| 375C | 53 | `bomb_fall_player_test` |
| 3791 | 71 | `bomb_hit_player` |
| 37D8 | 119 | `player_dies` |
| 384F | 53 | `player_select_sprite` |
| 3884 | 134 | `player_sprite_by_pos` |
| 390A | 137 | `blit50_to_backbuf` |
| 3993 | 144 | `blit_60_to_backbuf` |
| 3A23 | 137 | `blit50_to_vga` |
| 3AAC | 144 | `blit85_to_backbuf` |
| 3BC5 | 189 | `blit50_cliprows` |
| 3C82 | 116 | `draw_kill_counter` |
| 3CF6 | 179 | `draw_score` |
| 3DA9 | 137 | `blit_hud_small_digit` |
| 3E32 | 182 | `draw_lives_icons` |
| 3EE8 | 137 | `blit50_to_backbuf2` |
| 3F71 | 330 | `radio_call_airstrike` |
| 40BB | 59 | `radio_walk` |
| 40F6 | 33 | `radio_calc_pos` |
| 4117 | 91 | `enemy_kill_soldier` |
| 4172 | 88 | `enemy_kill_soldier_head` |
| 41CA | 102 | `enemy_kill_soldier_bazooka` |
| 4230 | 76 | `check_weapon_unlock` |
| 427C | 21 | `check_resupply` |
| 4291 | 213 | `blit_radio_clip` |
| 4366 | 189 | `radio_call_anim` |
| 4423 | 28 | `snd_mslexp` |
| 443F | 28 | `snd_endcnt` |
| 445B | 28 | `snd_goverend` |
| 4477 | 28 | `snd_chpblade` |
| 4493 | 28 | `snd_chponway` |
| 44AF | 28 | `snd_sbmrwarn` |
| 44CB | 28 | `snd_hcopt_play` |
| 44E7 | 21 | `snd_play_7` |
| 44FC | 21 | `snd_hcopt_play2` |
| 4511 | 28 | `snd_sbyell_play` |
| 452D | 43 | `snd_load_airsprt` |
| 4558 | 32 | `snd_menu_beep` |
| 4578 | 43 | `snd_load_roger` |
| 45A3 | 43 | `snd_play_airsprt` |
| 45CE | 19 | `snd_stop_sample` |
| 45E1 | 43 | `snd_play_roger` |
| 460C | 43 | `snd_load_chpblade` |
| 4637 | 43 | `snd_load_bombfal1` |
| 4662 | 43 | `snd_load_chponway` |
| 468D | 43 | `snd_load_bombexp` |
| 46B8 | 43 | `snd_load_bzkfire` |
| 46E3 | 43 | `snd_load_sbmrwarn` |
| 470E | 28 | `snd_load_sbyell` |
| 472A | 28 | `snd_snd3_0` |
| 4746 | 28 | `snd_snd3_?` |
| 4762 | 28 | `snd_snd3_1` |
| 477E | 28 | `snd_snd3_2` |
| 479A | 36 | `snd_snd3_3` |
| 47BE | 36 | `snd_snd3_4` |
| 47E2 | 28 | `snd_snd3_5` |
| 47FE | 26 | `snd_jmgun` |
| 4818 | 26 | `snd_sbmrfoot` |
| 4832 | 19 | `snd_sbmrfoot_play` |
| 4845 | 26 | `snd_gover2` |
| 485F | 26 | `player_walk_left` |
| 4879 | 27 | `player_walk_right` |
| 4894 | 33 | `player_calc_offset` |
| 48B5 | 156 | `blit_player` |
| 4951 | 189 | `blit_player_clipped` |
| 4A0E | 33 | `aim_left` |
| 4A2F | 33 | `aim_right` |
| 4A50 | 26 | `knife_left` |
| 4A6A | 27 | `knife_right` |
| 4A85 | 33 | `knife_calc_pos` |
| 4AA6 | 33 | `enemy_knife_calc_pos` |
| 4AC7 | 205 | `enemy_start_airstrike` |
| 4B94 | 235 | `enemy_decide_move` |
| 4C7F | 179 | `player_stand` |
| 4D32 | 79 | `player_duck` |
| 4D81 | 58 | `radio_hit_knife` |
| 4DBB | 72 | `player_hit_by_mg` |
| 4E03 | 86 | `player_hit_by_jet` |
| 4E59 | 91 | `player_hit_by_bomb` |
| 4EB4 | 91 | `player_hit_by_radio` |
| 4F0F | 98 | `player_hit_by_jeep` |
| 4F71 | 76 | `player_duck_hit` |
| 4FBD | 198 | `knife_throw_anim` |
| 5083 | 72 | `soldier_hit_knife` |
| 50CB | 91 | `soldier_hit_grenade` |
| 5126 | 98 | `soldier_hit_mg` |
| 5188 | 91 | `soldier_hit_bazooka` |
| 51E3 | 74 | `enemy_knife_move` |
| 522D | 499 | `enemy_choose_action` |
| 5420 | 780 | `player_fire_weapon` |
| 572C | 62 | `enemy_respawn` |
| 576A | 139 | `enemy_animate` |
| 57F5 | 172 | `enemy_knife_anim` |
| 58A1 | 149 | `enemy_grenade_anim` |
| 5936 | 275 | `enemy_radio_anim` |
| 5A49 | 71 | `enemy_flare_anim` |
| 5A90 | 189 | `blit_enemy_radio` |
| 5B4D | 137 | `blit_enemy50` |
| 5BD6 | 117 | `player_death_anim` |
| 5C4B | 137 | `blit_projectile50` |
| 5CD4 | 196 | `weapon_key_handler` |
| 5D98 | 185 | `blit150_to_backbuf` |
| 5E51 | 61 | `enemy_flare_setup` |
| 5E8E | 76 | `enemy_bazooka_setup` |
| 5EDA | 67 | `enemy_radio_setup` |
| 5F1D | 136 | `enemy_explosion_anim` |
| 5FA5 | 77 | `knife_setup` |
| 5FF2 | 144 | `knife_anim` |
| 6082 | 77 | `mg_setup` |
| 60CF | 83 | `grenade_setup` |
| 6122 | 165 | `grenade_anim` |
| 61C7 | 151 | `mg_bullet_anim` |
| 625E | 279 | `bazooka_anim` |
| 6375 | 76 | `flare_anim` |
| 63C1 | 76 | `enemy_knife_anim2` |
| 640D | 24 | `locate_cursor` |
| 6425 | 25 | `print_asciz` |
| 643E | 7 | `putchar` |
| 6445 | 34 | `show_backbuffer` |
| 6467 | 34 | `copy_bg_to_backbuf` |
| 6489 | 9 | `set_mode13h` |
| 6492 | 27 | `clear_vga` |
| 64AD | 27 | `clear_backbuffer` |
| 64C8 | 8 | `set_text_mode` |
| 64D0 | 23 | `cls` |
| 64E7 | 56 | `loadfile` |
| 651F | 80 | `set_palette` |
| 656F | 11 | `vga_palette_enable` |
| 657A | 73 | `pcx_to_scratch` |
| 65C3 | 73 | `pcx_to_vga` |
| 660C | 18 | `wait_vretrace` |
| 661E | 30 | `read_input` |
| 663C | 24 | `delay` |
| 6654 | 32 | `random_bx` |
| 6674 | 81 | `scroll_v` |
| 66C5 | – | `scroll_h_UNUSED` |
| 6716 | 81 | `scroll_h_small` |
| 6767 | 32 | `flash_white` |
| 6787 | 180 | `demo_enemy_walk` |
| 683B | 81 | `skip_locked_weapon` |
| 688C | 1722 | `timer_tick` |

## Appendix B: Variables (named)

Names are mine. `symbols.py` is the authoritative list. Offsets are inside the runtime segment.


**DATA**

| Offset | Name |
|---|---|
| A410 | `sprite_buffer` |
| F230 | `filebuf` |
| F978 | `letter_scancodes` |
| F992 | `slot_names` |
| F9EE | `name_buf` |
| FA05 | `save_slot` |
| FA07 | `name_cursor_col` |
| FA09 | `name_cursor_row_base` |
| FA0B | `cursor_colour` |
| FA0C | `arrow_sprite_off` |
| FA0E | `arrow_pos` |
| FA0F | `FA0F` |
| FA10 | `quit_flag` |
| FA12 | `pause_flag` |
| FA14 | `demo_flag` |
| FA16 | `menu_sel` |
| FA18 | `anim_base` |
| FA1A | `FA1A` |
| FA1C | `explosion_flag` |
| FA1E | `explosion_flag2` |
| FA20 | `explosion_byte` |
| FA21 | `hit_anim_flag` |
| FA23 | `hit_anim_base` |
| FA25 | `hit_anim_pos` |
| FA27 | `hit_anim_speed` |
| FA29 | `hit_anim_speed2` |
| FA2B | `hit_anim_speed3` |
| FA2D | `enemy_hit_flag` |
| FA2F | `enemy_hit_base` |
| FA31 | `enemy_hit_pos` |
| FA33 | `enemy_hit_speed` |
| FA35 | `enemy_hit_speed2` |
| FA37 | `enemy_hit_speed3` |
| FA39 | `death_anim_flag` |
| FA3B | `death_anim_base` |
| FA3D | `death_anim_pos` |
| FA3F | `death_anim_speed` |
| FA41 | `death_anim_speed2` |
| FA43 | `death_anim_speed3` |
| FA45 | `scroll_flags` |
| FA47 | `scroll_down_cnt` |
| FA49 | `scroll_h_cnt` |
| FA4B | `scroll_up_cnt` |
| FA4D | `level` |
| FA4F | `kills` |
| FA51 | `score_anim_cnt` |
| FA53 | `score` |
| FA55 | `key_ctrl` |
| FA56 | `key_alt` |
| FA57 | `game_mode` |
| FA59 | `cursor_pos` |
| FA5B | `last_timer` |
| FA5D | `saved_bp` |
| FA5F | `demo_key` |
| FA60 | `volume` |
| FA61 | `letter_off` |
| FA95 | `small_digit_off` |
| FAA9 | `digit_off` |
| FABD | `digit_x` |
| FABF | `digit_frame` |
| FAC1 | `score_speed` |
| FAC3 | `flash_pos` |
| FAC5 | `digit_ones_x` |
| FAC7 | `digit_tens_x` |
| FAC9 | `digit_hund_x` |
| FACB | `digit_hund` |
| FACD | `digit_tens` |
| FACF | `digit_ones` |
| FAD1 | `reg_file_name` |
| FADB | `reg_buffer` |
| FAE0 | `registered` |
| FBCC | `reg_input` |
| FBD3 | `reg_code` |

**WORLD**

| Offset | Name |
|---|---|
| 8728 | `sprite_file_buf` |
| F4ED | `enemy_level` |
| F531 | `radio_lives` |
| F537 | `radio_x_pos` |
| F539 | `radio_dead` |
| F577 | `bomb_x_pos` |
| F57B | `bomb_active` |
| F57D | `bomb_exploding` |
| F583 | `jet_active` |
| F58D | `intro_frame` |
| F58F | `intro_pos` |
| F591 | `intro_step` |
| F593 | `intro_timer` |
| F595 | `intro_speed` |
| F59D | `soldier_anim_cnt` |
| F59F | `soldier_active` |
| F5A3 | `soldier_pos` |
| F5BD | `jeep_dir` |
| F5BF | `gunner_dead` |
| F5C1 | `gunner_busy` |
| F5CF | `jeep_draw_off` |
| F5EB | `jeep_active` |
| F5ED | `jeep_anim_cnt` |
| F5EF | `jeep_x` |
| F5F1 | `jeep_row` |
| F5F3 | `jeep_screen_off` |
| F5F5 | `jeep_x_byte` |
| F61C | `eb_anim_speed` |
| F61E | `eb_anim_speed2` |
| F620 | `eb_anim_speed3` |
| F622 | `eb_anim_speed4` |
| F624 | `eb_sprite` |
| F626 | `eb_sprite2` |
| F628 | `enemy_bomb_x` |
| F62C | `enemy_bomb_state` |
| F62E | `flare_pos` |
| F632 | `flare_done` |
| F634 | `F634` |
| F636 | `radio_x` |
| F638 | `radio_busy` |
| F63A | `enemy_grenade_t` |
| F63E | `enemy_grenade_x` |
| F642 | `radio_timer` |
| F644 | `radio_dir` |
| F646 | `enemy_x` |
| F648 | `enemy_row` |
| F64A | `enemy_screen_off` |
| F64C | `enemy_move_timer` |
| F64E | `enemy_dir` |
| F650 | `enemy_proj_x` |
| F652 | `enemy_proj_row` |
| F654 | `enemy_proj_off` |
| F666 | `ea_sprite` |
| F668 | `ea_sprite2` |
| F66A | `enemy_action_busy` |
| F66C | `enemy_action` |
| F66E | `ea_speed` |
| F670 | `ea_speed2` |
| F672 | `ea_speed3` |
| F674 | `ea_speed4` |
| F688 | `enemy_active` |
| F68A | `enemy_anim_cnt` |
| F68C | `input_flags` |
| F68E | `enemy_think_timer` |
| F690 | `kills_this_round` |
| F74A | `hist_idx` |
| F74C | `x_history` |

**SPR**

| Offset | Name |
|---|---|
| 8728 | `sprite_file_buf` |
| A7F8 | `A7F8_table` |
| AD3E | `demo_phase` |
| AD40 | `demo_phase_cnt` |
| AD42 | `demo_key2` |
| AD44 | `demo_timer` |
| AD46 | `demo_walk_cnt` |
| ADA8 | `save_table_spr` |
| ADAC | `knife_dir` |
| ADAE | `knife_timer` |
| ADB0 | `mg_bullet_x` |
| ADB2 | `AD_B2` |
| ADB6 | `scroll_state` |
| ADB8 | `bomb_pos` |
| ADBA | `bomb_state` |
| ADBC | `clip_rows` |
| ADBE | `ADBE` |
| ADC0 | `ADC0` |
| ADC2 | `ADC2` |
| ADC4 | `ADC4` |
| ADC6 | `ADC6` |
| ADC8 | `ADC8` |
| ADCC | `knife_x_L` |
| ADCE | `ADCE` |
| ADD0 | `ADD0` |
| ADD2 | `grenade_pos` |
| ADD4 | `ADD4` |
| ADD6 | `ADD6` |
| ADD8 | `ADD8` |
| ADDA | `ADDA` |
| ADDC | `knife_x_R` |
| ADDE | `ADDE` |
| ADE0 | `ADE0` |
| ADE2 | `ADE2` |
| ADE4 | `ADE4` |
| ADE6 | `ADE6` |
| ADE8 | `ADE8` |
| ADEA | `ADEA` |
| ADEC | `weapon_sprite` |
| ADEE | `weapon_ammo` |
| ADF0 | `lives` |
| ADF2 | `AD_F2` |
| ADF6 | `AD_F6` |
| ADF8 | `AD_F8` |
| ADFA | `ADFA` |
| ADFC | `ADFC` |
| ADFE | `knife_screen_x` |
| AE00 | `knife_x` |
| AE02 | `knife_row` |
| AE04 | `anim_speed` |
| AE06 | `anim_speed2` |
| AE08 | `anim_speed3` |
| AE0A | `anim_speed4` |
| AE0C | `player_sprite` |
| AE0E | `player_sprite2` |
| AE10 | `player_x` |
| AE12 | `knife_height` |
| AE14 | `player_screen_off` |
| AE16 | `current_weapon` |
| AE18 | `busy` |
| AE1C | `standing` |
| AE1E | `dead` |
| AE20 | `weapon1_state` |
| AE22 | `weapon2_state` |
| AE24 | `weapon3_state` |
| AE26 | `weapon4_state` |
| AE28 | `weapon5_state` |
| AE2A | `AE2A` |
| AE2C | `AE2C` |

## Appendix C: DiamondWare STK entry points used

Names follow DiamondWare's published STK API and were matched by argument/return behaviour.

| Far address | Name | Use in the game |
|---|---|---|
| 06F4:0F90 | `dwsInit` | reset the sound system (before the menu, the in-game menu, game over) |
| 06F4:1086 | `dwsCheckHardware` | detection, far pointers into SND1:0xE748 / 0xE758 |
| 06F4:0518 | `dwsAutoDetect` | auto-detect, SND1:0xE758 / 0xE798 |
| 06F4:08F4 | `dwsdSetVolume` | one word on the stack (190 at start; 23–253 from the SOUND screen) |
| 06F4:0DA0 | `dwsdPlaySample` | far pointer to a play record; returns a handle (`retf 4`) — 33 call sites |
| 06F4:0EAC | `dwsdStopSample` | stop the menu music/loop (`snd_stop_sample`) |
| 0866:009C | `stkTimerInit` | rate index 0–3: PIT divisor 65536/32768/16384/8192 → 18.2/36.4/72.8/145.7 Hz; the game passes 2 (72.8 Hz); chains to the BIOS INT 8 every 4th tick |
| 0866:0123 | `stkTimerRead` | 32-bit tick counter in DX:AX |
| 0866:0067 | (timer stop) | called once at program exit |
| 06F4:074A | (shutdown) | called at program exit |
| 06F4:0996 | — | only from the unreferenced leftover routine at 0x055A |

## Appendix D: Asset inventory

| File | Bytes | Format | Content (sound names are read off the file names) |
|---|---|---|---|
| `AIRSPRT.DWD` | 20505 | DiamondWare DWD | air strike |
| `BOMBEXP.DWD` | 21791 | DiamondWare DWD | bomb explosion |
| `BOMBFAL.A` | 365 | RLE sprites 150×100, 1 frames | falling bomb |
| `BOMBFAL1.DWD` | 21675 | DiamondWare DWD | bomb falling whistle |
| `BZKFIRE.DWD` | 7974 | DiamondWare DWD | bazooka fire |
| `CHPBLADE.DWD` | 6895 | DiamondWare DWD | helicopter blades |
| `CHPONWAY.DWD` | 20824 | DiamondWare DWD | chopper on the way |
| `DEADCNT3.DWD` | 3147 | DiamondWare DWD | death countdown beep |
| `DWS.LIB` | 48851 | — | DiamondWare STK runtime |
| `ENDCNT.DWD` | 25205 | DiamondWare DWD | end count / game-over sting |
| `ENM.A` | 34494 | RLE sprites 90×60, 72 frames | enemy soldier: general pose set (aim, duck, throw, radio call, die) |
| `ERAD.A` | 24115 | RLE sprites 90×60, 42 frames | radio operator (dark glasses, handset) |
| `FGADD.PCX` | 33336 | PCX 320×200×256 | order-info nag screen |
| `GEXPL1.A` | 6791 | RLE sprites 150×100, 4 frames | explosion (small) |
| `GEXPL2.A` | 12982 | RLE sprites 150×100, 4 frames | explosion (large) |
| `GOVER2.DWD` | 6874 | DiamondWare DWD | game-over beep |
| `GOVEREND.DWD` | 25164 | DiamondWare DWD | game-over ending |
| `HC.EXE` | 532682 | — | the game |
| `HCA-Z.A` | 1505 | RLE sprites 50×10, 26 frames | alphabet A–Z (save names) |
| `HCABOUTG.A` | 1934 | RLE sprites 150×100, 1 frames | "Heavy Combat version 1.03" |
| `HCARROW.A` | 150 | RLE sprites 50×33, 1 frames | menu arrow |
| `HCBENABL.A` | 426 | RLE sprites 85×33, 1 frames | "BAZOOKA ENABLED" (unused separate copy) |
| `HCBG5.PCX` | 41178 | PCX 320×200×256 | battlefield background + palette |
| `HCENABLE.A` | 1293 | RLE sprites 85×33, 4 frames | weapon unlock banners (3 + empty) |
| `HCGENABL.A` | 446 | RLE sprites 85×33, 1 frames | "GRENADES ENABLED" (unused separate copy) |
| `HCGMENU.A` | 4531 | RLE sprites 150×100, 1 frames | in-game menu text (EXIT/HELP/LOAD/SAVE) |
| `HCGOVER1.A` | 1798 | RLE sprites 50×33, 8 frames | letters of "GAME OVER" |
| `HCLSLOTS.A` | 1358 | RLE sprites 150×100, 1 frames | LOAD GAME slot art |
| `HCMENABL.A` | 421 | RLE sprites 85×33, 1 frames | "MISSILES ENABLED" (unused separate copy) |
| `HCOPT.DWD` | 19414 | DiamondWare DWD | menu / option sound |
| `HCOPT.PCX` | 16380 | PCX 320×200×256 | help slide 1 |
| `HCOPT1.PCX` | 15539 | PCX 320×200×256 | help slide 2 (keyboard commands) |
| `HCOPT2.PCX` | 16517 | PCX 320×200×256 | help slide 3 |
| `HCPAUSE.A` | 1201 | RLE sprites 150×33, 1 frames | "PAUSE – PRESS ANY KEY" |
| `HCRANK1.PCX` | 38230 | PCX 320×200×256 | rank chart (final screen) |
| `HCREG.AME` | 2 | — | registration flag (01 01) |
| `HCSND.PCX` | 24827 | PCX 320×200×256 | sound / volume screen |
| `HCSSLOTS.A` | 1306 | RLE sprites 150×100, 1 frames | SAVE GAME slot art |
| `HCSWARE.A` | 3820 | RLE sprites 150×100, 1 frames | early nag text art (unreferenced) |
| `HCSWMSG.A` | 6270 | RLE sprites 150×100, 1 frames | registration message text art |
| `HCTITLE6.PCX` | 23699 | PCX 320×200×256 | title + main menu |
| `Heavy Combat (1995).ba1` | 0 | — |  |
| `IAFIX.BAT` | 96 | — | DOSBox launcher (later CD compilation) |
| `JEEPL.HC` | 27801 | RLE sprites 150×100, 18 frames | jeep, direction B |
| `JEEPR.HC` | 27804 | RLE sprites 150×100, 18 frames | jeep, direction A |
| `JENGN.DWD` | 3096 | DiamondWare DWD | jeep engine |
| `JETSHAD2.A` | 518 | RLE sprites 150×100, 1 frames | jet shadow |
| `JETSND1A.DWD` | 20667 | DiamondWare DWD | jet pass A |
| `JETSND1B.DWD` | 21416 | DiamondWare DWD | jet pass B |
| `JKILBZK4.A` | 25038 | RLE sprites 150×100, 8 frames | soldier killed by bazooka |
| `JLBZK4.A` | 25038 | RLE sprites 150×100, 8 frames | soldier killed by bazooka (other side) |
| `JMGUN.DWD` | 2280 | DiamondWare DWD | jeep machine gun |
| `MSLEXP.DWD` | 27769 | DiamondWare DWD | missile explosion |
| `NUM.HC` | 1315 | RLE sprites 50×20, 10 frames | score digits |
| `PMADD.PCX` | 23649 | PCX 320×200×256 | order-info nag screen |
| `READ.ME` | 1613 | — | install/shareware text |
| `ROGER.DWD` | 16222 | DiamondWare DWD | voice "Roger" |
| `SB4ESCRN.A` | 1036 | RLE sprites 90×60, 1 frames | wounded soldier sprite (unreferenced) |
| `SBMRFOOT.DWD` | 1912 | DiamondWare DWD | soldier footsteps |
| `SBMRL.HC` | 9669 | RLE sprites 90×60, 13 frames | red-shirted soldier, facing left |
| `SBMRR.HC` | 9666 | RLE sprites 90×60, 13 frames | red-shirted soldier, facing right |
| `SBMRWARN.DWD` | 20802 | DiamondWare DWD | soldier warning |
| `SBYELL.DWD` | 19204 | DiamondWare DWD | yell |
| `SGAME1.HC` | 400 | — | save game |
| `SGAME2.HC` | 400 | — | save game |
| `SGAME3.HC` | 400 | — | save game |
| `SGAME4.HC` | 400 | — | save game |
| `SND.HC` | 57579 | DWD bank | 6 sounds played from memory |
| `SND3.HC` | 38670 | DWD bank | 7 sounds played from memory |
| `SNUM.HC` | 702 | RLE sprites 50×33, 10 frames | HUD digits |
| `SOL.A` | 42526 | RLE sprites 90×60, 80 frames | player soldier |
