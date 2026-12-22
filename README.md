# Minecraft RISC-V Computer

This project implements a **RISC-V computer inside Minecraft**, using Minecraft entities and datapack functions to simulate a processor, memory, and a graphical display.

Programs can be written in C or RISC-V assembly, cross-compiled into machine code, and converted into Minecraft functions that execute directly inside the game.

The system features:

* **32-bit RISC-V architecture** (`RV32IMF` target configuration).
* A custom instruction set implementation, including integer arithmetic, memory operations, control flow, and selected floating-point instructions.
* A **64 x 64 pixel display** supporting 16,777,216 colors.
* A memory address space simulated inside the Minecraft world.
* A cross-compilation toolchain using GCC, Docker, and Python scripts.
* A test suite to verify instruction behavior directly in Minecraft.

## Requirements

* **Minecraft version:** `26.3`
* Docker and Docker Compose for cross-compilation.
* Python 3 for generating Minecraft functions.
* GCC for local development and optionally SDL2 for debugging.

## Why ?

Why not

# How to code

## Editing the Code

Each program is a folder of `./datapacks/Computer/data/computer/function/program/<name>/` holding its `.c` / `.s` sources (e.g. `mandelbrot/main.c`, `llama2/llama2.c`). To add a program, create a new folder there.

Utility functions are available in `./datapacks/sdk/lib/` (include them as `"lib/stdio.h"`):
- `lib/stdio.h` / `lib/stdio.c` exposes `my_printf`, `my_stdin`, `my_atoi`, `my_itoa`
- `lib/display.h` / `lib/display.c` exposes `init_display`, `close_display`, `write_pixel`, `draw_char`, `draw_string`, `flush_display`

To debug your program locally, compile it with GCC and the SDL2 library using the `-DLOCAL` flag.

### Notes

* Do not use any standard library functions.

# How to Cross-Compile

## Compile and Generate

Run the following command from the `datapacks/` directory:

```bash
cd datapacks
PROG=mandelbrot docker compose up
```

This runs inside the Docker container (`sdk/Makefile`, then `generate_program_mcfunction.py <name>`):

1. **Compiles** the sources of `program/<name>/` with `riscv32-unknown-linux-gnu-gcc -march=rv32imf -mabi=ilp32f -O3`, and links them at address `0x0000` with the SDK lib (`sdk/lib/libsdk.a`, only the functions the program does not define itself).
2. **Generates** `program.elf`, `program.lst` (disassembly), `program.bin` and `output_dump.txt` next to the sources.
3. **Converts** the hexdump into `computer:program/<name>/load` and `run`, plus the [pre-decoded instructions](#pre-decoded-instructions-fast-path) of the `.text` section in `computer:predecoded/<name>/`.

# How to Load the Program in Minecraft

Run the following commands in Minecraft:

```mcfunction
/reload
/function computer:program/<name>/load
```

# How to Run the Program in Minecraft

## Run Until Completion

To execute the program until it finishes (or 500000 cycles), run:

```mcfunction
/function computer:cycle/run_until_end
```

Note:
`computer:program/<name>/run` does `load` + `computer:cycle/run_until_end`.

## Run step by step

To execute one cycle at a time:

```mcfunction
/function computer:cycle/do_cycle
```

## Run at calibrated speed

First, measure the number of cycles your machine can execute per tick:

```mcfunction
/function computer:debug/compute_speed
```

This runs a benchmark and stores the result in the `_cycles_per_tick` scoreboard. Then, to advance the CPU by that many cycles each time:

```mcfunction
/function computer:cycle/do_n_cycles
```

Call this once per tick (e.g. from a repeating command block) to run the CPU at full speed.

# Screen Specifications

The display is a **64 x 64 pixel screen** supporting 16,777,216 colors (32-bit ARGB format).

## Display Properties

| Property                   | Value                     |
| -------------------------- | ------------------------- |
| Resolution                 | 64 x 64 pixels            |
| Total pixels               | 4,096                     |
| Color depth                | 32 bits per pixel (ARGB)  |
| Number of colors           | 16,777,216 + alpha        |
| Storage size per pixel     | 32 bits (4 bytes)         |
| Total reserved memory      | `0xC000` bytes            |
| Start address              | `0x0FFF_0000`             |
| End address                | `0x0FFF_BFFF`             |

## Memory Layout

Each pixel occupies **4 bytes** in memory in **ARGB format** (signed 32-bit integer). The alpha channel must be set to `0xFF` for opaque pixels.

| Color   | ARGB hex     | Signed int32  |
| ------- | ------------ | ------------- |
| Red     | `0xFFFF0000` | `-65536`      |
| Green   | `0xFF00FF00` | `-16711936`   |
| Blue    | `0xFF0000FF` | `-16776961`   |
| Black   | `0xFF000000` | `-16777216`   |
| White   | `0xFFFFFFFF` | `-1`          |

Example in C:
```c
write_pixel(x, y, 255, r, g, b);
```

The last byte of the first row is located at `0x0FFF_00FF`, since each row occupies `64 x 4 = 256` bytes. Pixels are stored in row-major order: `address = base + (y * 64 + x) * 4`.

# Peripherals (Memory-Mapped I/O)

All peripherals are accessed through memory-mapped I/O (MMIO). Reading from or writing to these addresses interacts directly with the corresponding hardware.

## "Peripheral" Map

| Address Range               | Peripheral         | Access | Description                                      |
| --------------------------- | ------------------ | ------ | ------------------------------------------------ |
| `0x0FFE_0000 - 0x0FFE_001C` | 7-Segment Displays | Write  | 8 displays, 4 bytes each                         |
| `0x0FFE_0100`               | Player Input       | Read   | Movement keys as a bitmask (see below)           |
| `0x0FFE_0104`               | Mouse Clicks       | R/W    | Click bitmask; consumer **must** write `0` to clear  |
| `0x0FFE_0108`               | Cursor X           | Read   | X coordinate of pixel aimed at (0-63), or `-1` if off screen |
| `0x0FFE_010C`               | Cursor Y           | Read   | Y coordinate of pixel aimed at (0-63), or `-1` if off screen |
| `0x0FFE_0200 - 0x0FFE_0203` | Random             | Read   | Random value, changes every cycle                |
| `0x0FFE_0300`               | Clock              | Read   | Cycle count since startup                        |
| `0x0FFE_0500`               | Stdout Control     | Write  | Write `1` to send buffer to chat                 |
| `0x0FFE_0504 - 0x0FFE_05FF` | Stdout Buffer      | Write  | Null-terminated string to display (max 251 chars + null)|
| `0x0FFE_0600`               | Stdin Control      | Write  | Write `1` to request input (blocks CPU until received) |
| `0x0FFE_0604 - 0x0FFE_06FF` | Stdin Buffer       | Read   | Null-terminated string from user (max 251 chars + null) |
| `0x0FFF_0000 - 0x0FFF_BFFF` | Screen             | Write  | 64×64 pixel display, 32 bits per pixel (ARGB)    |

## 7-Segment Displays

Eight 7-segment displays are mapped starting at `0x0FFE_0000`, each occupying 4 bytes (word-aligned). Each display accepts a value from `0` to `9`.

| Address        | Display            |
| -------------- | ------------------ |
| `0x0FFE_0000`  | Digit 0 (leftmost) |
| `0x0FFE_0004`  | Digit 1            |
| `0x0FFE_0008`  | Digit 2            |
| `0x0FFE_000C`  | Digit 3            |
| `0x0FFE_0010`  | Digit 4            |
| `0x0FFE_0014`  | Digit 5            |
| `0x0FFE_0018`  | Digit 6            |
| `0x0FFE_001C`  | Digit 7 (rightmost)|

## Player Input

The player input register at `0x0FFE_0100` is a bitmask updated every cycle, reflecting the keys currently held by the nearest player:

| Bit | Mask    | Key         |
| --- | ------- | ----------- |
| 0   | `0x01`  | Forward     |
| 1   | `0x02`  | Backward    |
| 2   | `0x04`  | Left        |
| 3   | `0x08`  | Right       |
| 4   | `0x10`  | Jump        |
| 5   | `0x20`  | Sneak       |
| 6   | `0x40`  | Sprint      |
Example in C:

```c
volatile uint32_t *input = (volatile uint32_t *)0x0FFE0100;
uint32_t keys = *input;
if (keys & 0x01) { /* forward */ }
if (keys & 0x10) { /* jump */ }
```

## Mouse Clicks

The mouse click register at `0x0FFE_0104` is a bitmask with the following layout:

| Bit | Mask   | Button      |
| --- | ------ | ----------- |
| 0   | `0x01` | Left Click  |
| 1   | `0x02` | Right Click |

**Important**: The CPU only sets bits when the register is `0`. The consumer (your program) must write `0` to `0x0FFE_0104` after reading to signal it is ready for the next click event.

Example in C:

```c
#define MOUSE_CLICKS (*(volatile uint32_t *)0x0FFE0104)

uint32_t clicks = MOUSE_CLICKS;
if (clicks & 0x01) { /* left click */ }
if (clicks & 0x02) { /* right click */ }
MOUSE_CLICKS = 0; // clear to accept next click
```

## Stdout / Stdin

To request a message from the user, use `my_stdin` from `lib/stdio.h`

```c
char buf[252];
const char *input = my_stdin(buf, sizeof(buf));
```

To print a message to the Minecraft chat, use `my_printf` from `lib/stdio.h`

```c
my_printf("fibo(%u) = %u", n, res);
```

# Memory Address Space

The available address range is:

```text
0x0000_0000 - 0x0FFF_FFFF
```

The usable address space is limited by chunk loading distance.

The range `0x1000_0000 - 0xFFFF_FFFF` is mapped to `0x0000_0000 - 0x7FFF_FFFF`. Therefore, **avoid using addresses in the `0x1000_0000 - 0xFFFF_FFFF` range**.

# Registers

Each register can hold a maximum value of:

```text
0xFFFF_FFFF
```

# Instruction Set

The following table lists the supported and unsupported instructions.

* ✅ Supported
* ❌ Not supported

## Upper Immediate and Arithmetic Instructions

| Status | Instruction |
| ------ | ----------- |
| ✅     | `lui`       |
| ✅     | `auipc`     |
| ✅     | `addi`      |
| ✅     | `slti`      |
| ✅     | `sltiu`     |
| ✅     | `xori`      |
| ✅     | `ori`       |
| ✅     | `andi`      |
| ✅     | `slli`      |
| ✅     | `srli`      |
| ✅     | `srai`      |
| ✅     | `add`       |
| ✅     | `sub`       |
| ✅     | `sll`       |
| ✅     | `slt`       |
| ✅     | `sltu`      |
| ✅     | `xor`       |
| ✅     | `srl`       |
| ✅     | `sra`       |
| ✅     | `or`        |
| ✅     | `and`       |

## Memory Instructions

| Status | Instruction |
| ------ | ----------- |
| ✅     | `lb`        |
| ✅     | `lh`        |
| ✅     | `lw`        |
| ✅     | `lbu`       |
| ✅     | `lhu`       |
| ✅     | `sb`        |
| ✅     | `sh`        |
| ✅     | `sw`        |
| ✅     | `flw`       |
| ✅     | `fsw`       |

## Control Flow Instructions

| Status | Instruction |
| ------ | ----------- |
| ❌     | `fence`     |
| ❌     | `fence.tso` |
| ❌     | `ecall`     |
| ❌     | `ebreak`    |
| ❌     | `pause`     |
| ✅     | `jal`       |
| ✅     | `jalr`      |
| ✅     | `beq`       |
| ✅     | `bne`       |
| ✅     | `blt`       |
| ✅     | `bge`       |
| ✅     | `bltu`      |
| ✅     | `bgeu`      |

## Pseudo-Instructions

| Status | Instruction | Equivalent         |
| ------ | ----------- | ------------------ |
| ✅     | `nop`       | `addi x0, x0, 0`   |
| ✅     | `mv`        | `addi rd, rs1, 0`  |
| ✅     | `not`       | `xori rd, rs1, -1` |

## Multiplication and Division Instructions

| Status | Instruction |
| ------ | ----------- |
| ✅     | `mul`       |
| ✅     | `mulh`      |
| ✅     | `mulhsu`    |
| ✅     | `mulhu`     |
| ✅     | `div`       |
| ✅     | `divu`      |
| ✅     | `rem`       |
| ✅     | `remu`      |

## Floating-Point Instructions

| Status | Instruction |
| ------ | ----------- |
| ✅     | `fmadd.s`   |
| ✅     | `fmsub.s`   |
| ✅     | `fnmsub.s`  |
| ✅     | `fnmadd.s`  |
| ✅     | `fadd.s`    |
| ✅     | `fsub.s`    |
| ✅     | `fmul.s`    |
| ✅     | `fdiv.s`    |
| ❌     | `fsqrt.s`   |
| ✅     | `fsgnj.s`   |
| ✅     | `fsgnjn.s`  |
| ✅     | `fsgnjx.s`  |
| ✅     | `fmin.s`    |
| ✅     | `fmax.s`    |
| ✅     | `fcvt.w.s`  |
| ✅     | `fcvt.wu.s` |
| ✅     | `fmv.x.w`   |
| ✅     | `feq.s`     |
| ✅     | `flt.s`     |
| ✅     | `fle.s`     |
| ✅     | `fclass.s`  |
| ✅     | `fcvt.s.w`  |
| ✅     | `fcvt.s.wu` |
| ✅     | `fmv.w.x`   |

# Pre-decoded Instructions (fast path)

Decoding an instruction at runtime (opcode, registers and immediate extracted with shifts and masks, then a dispatch tree) costs more than many instructions themselves. Since the code does not change, `generate_program_mcfunction.py` decodes every instruction of the ELF `.text` section ahead of time with `predecode.py` and writes one function per PC:

```mcfunction
# computer:predecoded/main/pc_0
# addi x2, x2, -896
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -896
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 4
return 1
```

Registers, immediates and the next PC are hard-coded, so `cycle/do_cycle` runs a single macro call (`cycle/run_predecoded`) instead of fetch + decode + dispatch:

* **Fast path:** `computer:predecoded/<predecoded_prog>/pc_<pc>` exists, it executes the instruction.
* **Slow path:** no function for this PC (or the mode is off), `cycle/slow_path` runs the original fetch + decode + dispatch. With `debug` on, it logs `Slow path at PC=... opcode=...`.

Every opcode is pre-decoded except `SYSTEM`.

**Generation options** (environment variables of `generate_program_mcfunction.py` and `generate_test_suite.py`):

* `NO_PREDECODE=1`: do not generate the pre-decoded functions (slow path only), useful to compare both paths.

# Running the Test Suite in Minecraft

Generate the test suite by running:

```bash
cd datapacks
python3 generate_test_suite.py
```

Then, in Minecraft, run:

```mcfunction
/reload
/function computer:tests/ut/testsuite
/function computer:tests/e2e/testsuite
```

Each e2e test gets its own pre-decoded functions (`computer:predecoded/e2e/<test>/`), so the suite runs on the fast path. The last line, `[PREDECODE] - pc_predecoded_hit: X, pc_predecoded_miss: Y`, shows how many cycles ran on the fast and slow path. Generate with `NO_PREDECODE=1 python3 generate_test_suite.py` to test the slow path only.

# Additional Notes

* **Performance:** The system executes approximately 1500 instructions per second, depending on your PC.
