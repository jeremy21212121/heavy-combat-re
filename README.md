# Heavy Combat (1997), reverse-engineered

An independent technical analysis of **Heavy Combat v1.03**, a 1997 MS-DOS shareware game by Scott Bias: a complete annotated disassembly, a partial reconstruction of its source code, the tooling that produced both, and a report explaining how the game works.

I played this game as a kid, found it again on the [Internet Archive](https://archive.org/details/msdos_Heavy_Combat_1995) and got curious about how it was made. The short answer: it was written in **[MoonRock](https://github.com/DosWorld/moonrock)**, a BASIC-like hobbyist compiler that translates source into x86 assembly, with every byte of video, keyboard, file and timer access hand-written in inline assembly. The long answer is [`analysis/REPORT.md`](analysis/REPORT.md).

<p>
  <img src="analysis/screenshots/01_boot_title_menu.png" width="320" alt="Heavy Combat title screen and main menu">
  <img src="analysis/screenshots/07_gameplay_explosions.png" width="320" alt="Heavy Combat gameplay">
</p>

## At a glance

| | |
|---|---|
| Language | MoonRock BASIC (Rowan Crowe, 1994–98): source → x86 assembly → MASM/TASM → `LINK`. Built with `/3` (80386 code), `/E` (EXE) and `/F` (far calls). |
| Third-party code | Exactly one library: DiamondWare Sound Toolkit 2.20 (`DWS.LIB`) |
| Graphics | VGA mode 13h (320×200, 256 colours), double-buffered, with hand-written PCX and sprite decoders |
| Executable | 532,682 bytes: 28 KB of game code in 225 routines, 19 KB of sound-toolkit code, and about 530 KB of screens, sprites and sounds loaded up front |
| Assets | 9 PCX screens, 30 sprite files in a custom RLE format, 33 digitised 8-bit mono sounds |
| Speed | A 72.8 Hz timer, but at most one update per pass through the main loop, so the game runs in slow motion on a slow CPU: measured 10 to 73 updates per second from 386SX to Pentium class |
| Requirements in 1997 | A 386, VGA, 530 KB of free conventional memory, and it "must be run from dos" |

## What I found

- **Identifying the compiler.** The EXE has no version string or signature. MoonRock was confirmed by compiling small test programs with the real `MRC.EXE` v0.50 inside a DOS emulator and matching the generated code: the register-saving prologues, the `push cs` / `call` / `retf` call sequence, the 2 KB stack segment, the length-prefixed strings.
- **No abstraction anywhere.** A pixel is a byte written to memory address `A000`. The keyboard is BIOS `int 16h`; CTRL and ALT are two bits of a byte the BIOS keeps at `0x40:0x17`. Each frame is copied to the screen after polling I/O port `3DA` for the vertical retrace. The kill counter's digits are extracted by repeatedly subtracting 100, then 10, then 1.
- **Game speed is CPU speed.** The sound toolkit's timer ticks at 72.8 Hz, but the game handles one tick per loop pass and drops the rest. That is why it runs faster the more cycles DOSBox is given. Measured on emulated CPUs with QEMU's `-icount`:

  | Emulated CPU (approximate) | Game updates per second |
  |---|---|
  | Pentium | 72.9 |
  | 486DX2-66 | 63.7 |
  | 486SX-33 | 41.8 |
  | 386DX-40 | 20.0 |
  | 386SX-20 | 10.3 |

- **Development leftovers, still in the binary.** A routine nobody calls that saves one of the game's sprite files to disk, most likely from the author's sprite-building tool; file names `hca.a` to `hcz.a` from an earlier one-file-per-letter layout; and files that ship but are never opened (an old text nag screen, a wounded soldier, and three single-banner predecessors of `hcenable.a`).
- **Copy-paste as abstraction.** Each animation has its own group of six global variables and its own routine, the sprite decoder is pasted into about 30 routines, and the four menus are variations on one key-handling loop.
- **The gameplay, mapped.** Weapons unlock at 10, 20 and 30 kills; enemies escalate from radio operators to jeeps to soldiers; the AI is lookup tables plus a ring buffer of the last four positions; the attract mode plays by setting the same key variables the keyboard handler uses; save files are 400 bytes with the name stored as letter indexes; and shareware "registration" is a six-digit string comparison that writes a two-byte flag file.

<p>
  <img src="analysis/screenshots/08_demo_mode_sheet.png" alt="Six screenshots of the game's attract mode">
</p>

## Repository layout

```
.
├── HvyCom95/                         the game itself (not included; see below)
└── analysis/
    ├── REPORT.md                     the full technical report: start here
    ├── HC_RECONSTRUCTED.MOO          partial source reconstruction in MoonRock syntax
    ├── annotated/HC_annotated.lst    complete annotated disassembly (the ground truth)
    ├── funcs/                        raw disassembly of each of the 225 routines
    ├── functions.txt                 routine index (offset, size)
    ├── vars.txt, callgraph.txt       variable and call graphs
    ├── exe_strings.txt               strings in the executable
    ├── ghidra_info.txt, ghidra_decomp.c   Ghidra metadata and decompiler output
    ├── screenshots/                  the game running in QEMU
    ├── export/saved_games.txt        decoded save-game records
    ├── ghidra_scripts/               scripts for Ghidra headless mode
    │
    │  static analysis
    ├── mz.py                         MZ loader and capstone disassembler
    ├── linear.py                     linear sweep        -> disasm_linear.txt
    ├── functions.py                  routine discovery   -> funcs/, functions.txt
    ├── analyze.py                    variables and calls -> vars.txt, callgraph.txt
    ├── symbols.py                    every name given to a routine or variable
    ├── ann.py, gen_listing.py        annotated views     -> annotated/HC_annotated.lst
    ├── show.py, show.sh              lookups in the linear disassembly
    │
    │  dynamic analysis
    ├── fatimg.py                     FAT images with no external dependencies
    ├── vm.py                         QEMU + FreeDOS driven through the monitor socket
    ├── gdbstub.py                    GDB remote-serial-protocol client for real-mode debugging
    ├── tickrate.py                   measures game updates per guest second
    │
    │  assets
    └── export_assets.py              PCX → PNG, RLE sprites → PNG sheets, DWD sounds → WAV
```

## How it was done

1. **Static analysis.** Ghidra 12.2 in headless mode gave a first overview of the 16-bit real-mode executable. Because the game has no symbols, I wrote a small capstone-based toolchain that discovers routines from the compiler's call idioms, tracks segment registers to find variables, and renders annotated listings. Every statement in the report can be checked against `annotated/HC_annotated.lst`.
2. **Compile and compare.** MoonRock v0.50 was run inside QEMU to compile reference programs, which is what pinned down the language and its switches.
3. **Dynamic analysis.** The game was booted in FreeDOS under QEMU: the monitor socket for screenshots and memory sampling, the GDB stub for breakpoints, and `-icount` to pin the CPU speed for the timing measurements.
4. **File formats.** The PCX, RLE sprite, DWD sound and save-game formats were reverse-engineered from the game's own decoders and verified by exporting them with `export_assets.py`.

The analysis was a collaboration. I directed the work, reviewed it and wrote up these results; the bulk of the disassembly, measurement and tooling was done by an AI coding agent, **ZCode**, running the **[GLM-5.4](https://docs.z.ai/guides/llm/glm-5.4)** model from Z.ai. It got the game's timing wrong the first time (assumed instead of measured), which was caught by noticing that the game speeds up in DOSBox. The measurements above are the corrected version.

## Reproducing

You need Python 3 with `capstone` and `Pillow`, and your own copy of the game. The game's page on the Internet Archive is stream-only (it plays in the browser there, but there is no download button), so the direct link to its zip is used below. Unzipping it in the repository root creates the `HvyCom95/` folder that the tools expect.

```bash
git clone https://github.com/jeremy21212121/heavy-combat-re
cd heavy-combat-re
python3 -m pip install capstone pillow

# The game is not in this repository. Download it and unzip it right here.
curl -L -o HeavyCombat.zip "https://cors.archive.org/cors/msdos_Heavy_Combat_1995/Heavy_Combat_1995.zip"
unzip HeavyCombat.zip        # creates HvyCom95/ (HC.EXE and its data files)

cd analysis
python3 -I linear.py          # disasm_linear.txt
python3 -I functions.py       # funcs/*.asm, functions.txt
python3 -I analyze.py         # vars.txt, callgraph.txt
python3 -I gen_listing.py     # annotated/HC_annotated.lst
python3 -I export_assets.py   # export/: PNG screens, sprite sheets, WAV sounds
```

The Ghidra step and the QEMU/FreeDOS virtual machine are described in [REPORT.md, section 9](analysis/REPORT.md#9-deliverables-and-how-to-reproduce).

## Copyright and scope

- Heavy Combat is © 1997 Scott Bias. This repository contains no game files, artwork or audio: only the analysis, the tooling, and screenshots of the game running.
- The reconstruction covers 69 of the 225 routines and is not a buildable project. Every procedure and variable name is a descriptive guess; the originals are lost. Statements marked *(inferred)* in the report are conclusions rather than observations.

## Credits

- **Heavy Combat** was created by Scott Bias and released as shareware in 1997.
- **MoonRock**, the language the game is written in, was created by Rowan Crowe.
- **Analysis, tooling and write-up**: Jeremy Poole, with the ZCode coding agent powered by [GLM-5.4](https://docs.z.ai/guides/llm/glm-5.4) (Z.ai) doing the disassembly, the measurements and the tooling under direction and review.
