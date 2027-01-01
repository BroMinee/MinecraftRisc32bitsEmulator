# Hardware reference

[← Back to README](../README.md)

## CPU

* 32 integer registers `x0`-`x31` (32 bits) and 32 float registers `f0`-`f31` (single precision).
* Address space: `0x0000_0000` - `0xFFFF_FFFF`.

### Instruction set

The CPU implements `RV32IMF`, **except** the instructions below:

| Extension | Not supported |
| --------- | ------------- |
| RV32I (base) | `fence`, `fence.tso`, `ecall`, `ebreak`, `pause` |
| F (single-precision float) | `fsqrt.s` (use `sqrtf` from `lib/math.h`) |

<details>
<summary>Full list of supported instructions</summary>

| Group | Instructions |
| ----- | ------------ |
| Upper immediate | `lui`, `auipc` |
| Arithmetic (immediate) | `addi`, `slti`, `sltiu`, `xori`, `ori`, `andi`, `slli`, `srli`, `srai` |
| Arithmetic (register) | `add`, `sub`, `sll`, `slt`, `sltu`, `xor`, `srl`, `sra`, `or`, `and` |
| Memory | `lb`, `lh`, `lw`, `lbu`, `lhu`, `sb`, `sh`, `sw`, `flw`, `fsw` |
| Control flow | `jal`, `jalr`, `beq`, `bne`, `blt`, `bge`, `bltu`, `bgeu` |
| Multiplication / division | `mul`, `mulh`, `mulhsu`, `mulhu`, `div`, `divu`, `rem`, `remu` |
| Float arithmetic | `fadd.s`, `fsub.s`, `fmul.s`, `fdiv.s`, `fmin.s`, `fmax.s`, `fmadd.s`, `fmsub.s`, `fnmsub.s`, `fnmadd.s` |
| Float sign | `fsgnj.s`, `fsgnjn.s`, `fsgnjx.s` |
| Float comparison | `feq.s`, `flt.s`, `fle.s`, `fclass.s` |
| Float conversion / move | `fcvt.w.s`, `fcvt.wu.s`, `fcvt.s.w`, `fcvt.s.wu`, `fmv.x.w`, `fmv.w.x` |

Pseudo-instructions (`nop`, `mv`, `not`...) work since they are aliases of the instructions above.

</details>

### Limitations

* **Misaligned accesses are not supported.** A word access (`lw`, `sw`, `flw`, `fsw`) must be at an address multiple of 4, and a half-word access (`lh`, `lhu`, `sh`) must not cross a word boundary. Otherwise the CPU silently reads or writes the wrong bytes, without any error. GCC aligns everything by default: this only matters with pointer casts or packed structs.
* **No `inf` / `NaN`.** A float operation whose result is infinite or `NaN` (overflow, division by zero, conversion of a too large value...) does not follow IEEE 754: it stops the program with an [error](programming.md#6-errors-and-debug-logs).

## Memory map

The peripherals are memory-mapped: read or write these addresses to use them.

| Address | Peripheral | Access |
| ------- | ---------- | ------ |
| `0x0FFE_0000 - 0x0FFE_001C` | [7-segment displays](#7-segment-displays) | Write |
| `0x0FFE_0100` | [Keyboard](#keyboard) | Read |
| `0x0FFE_0104` | [Mouse clicks](#mouse) | Read / Write |
| `0x0FFE_0108` | [Cursor X](#mouse) | Read |
| `0x0FFE_010C` | [Cursor Y](#mouse) | Read |
| `0x0FFE_0200` | [Random value](#random-value) | Read |
| `0x0FFE_0300` | [Clock](#clock): cycles since startup | Read |
| `0x0FFE_0304` | [Real time](#real-time): time of day in seconds | Read |
| `0x0FFE_0500` | [Stdout control](#chat-stdout--stdin) | Write |
| `0x0FFE_0504 - 0x0FFE_05FF` | [Stdout buffer](#chat-stdout--stdin) | Write |
| `0x0FFE_0600` | [Stdin control](#chat-stdout--stdin) | Write |
| `0x0FFE_0604 - 0x0FFE_06FF` | [Stdin buffer](#chat-stdout--stdin) | Read |
| `0x0FFF_0000 - 0x0FFF_BFFF` | [Screen](#screen) | Write |

All other addresses are RAM.

## 7-segment displays

8 displays, one word each, from `0x0FFE_0000` (leftmost) to `0x0FFE_001C` (rightmost). Write a value from `0` to `9`.

## Keyboard

`0x0FFE_0100` holds the keys currently held by the player, updated every tick:

| Bit | Mask | Key | SDK constant |
| --- | ---- | --- | ------------ |
| 0 | `0x01` | Forward | `KEY_FORWARD` |
| 1 | `0x02` | Backward | `KEY_BACKWARD` |
| 2 | `0x04` | Left | `KEY_LEFT` |
| 3 | `0x08` | Right | `KEY_RIGHT` |
| 4 | `0x10` | Jump | `KEY_JUMP` |
| 5 | `0x20` | Sneak | `KEY_SNEAK` |
| 6 | `0x40` | Sprint | `KEY_SPRINT` |

With the SDK: `get_keys()`.

## Mouse

**Clicks are only detected with the "Mouse" stick in hand.** It is given to every player when a program is loaded (`computer:reset`): if you lose it, reload the program.

* `0x0FFE_0104`: clicks. Bit 0 (`0x01`) = left click, bit 1 (`0x02`) = right click.
* `0x0FFE_0108` / `0x0FFE_010C`: X / Y coordinate (0-63) of the pixel aimed at, or `-1` if off screen.

**The program must write `0` to `0x0FFE_0104` after reading a click**: the CPU only records a new click when the register is `0`.

With the SDK: `get_mouse()` (clears the register for you), `get_cursor_x()`, `get_cursor_y()`.

## Random value

A 32-bit read (`lw`) at `0x0FFE_0200` returns a random number between `0` and `2^31 - 1` (31 random bits).

> **Lazy access:** the random value is not written to memory every cycle: a new one is generated each time an instruction reads it. For your program, this is the same as a value that changes every cycle.

## Clock

A 32-bit read (`lw`) at `0x0FFE_0300` returns the number of cycles executed since startup.

> **Lazy access:** the clock is not written to memory every cycle: the cycle counter is only copied when an instruction reads it. For your program, this is the same as a value updated every cycle.

> **Pre-decoded blocks:** a [basic block](internals.md#basic-blocks) counts all its instructions when it starts, so a read in the middle of a block is ahead by up to 31 cycles.

With the SDK: `get_cycles()` (`lib/timer.h`).

## Real time

A 32-bit read (`lw`) at `0x0FFE_0304` returns the real time of day of the machine running Minecraft, in seconds (`0` to `86399`, `hh * 3600 + mm * 60 + ss`). The difference of two reads is the real time elapsed, whatever the speed of the emulator: add `86400` when it is negative (midnight passed).

> **Resolution:** one second. The time is the timestamp of a repeating command block at `17 -1 27` (under the map), which runs every tick (placed by `computer:reset`, also used by `computer:debug/compute_speed`). It reads `0` if the command block has not run yet.

With the SDK: `get_time_of_day()`, or a stopwatch (`lib/timer.h`):

```c
stopwatch_t sw;
stopwatch_start(&sw);
/* ... */
my_printf("%d s, %u cycles", stopwatch_seconds(&sw), stopwatch_cycles(&sw));
```

## Chat (stdout / stdin)

* **Stdout**: write a null-terminated string (max 251 chars) to the buffer at `0x0FFE_0504`, then write `1` to `0x0FFE_0500` to send it to the chat. A byte outside 32-126 (other than newline) is shown as an obfuscated `X`.
* **Stdin**: write `1` to `0x0FFE_0600`. The CPU blocks until the player answers, then the null-terminated string (max 251 chars) is at `0x0FFE_0604`.

With the SDK: `my_printf(...)` and `my_stdin(buf, size)`.

## Screen

64 x 64 pixels, one 32-bit word per pixel in **ARGB** format, stored row by row:

```text
address = 0x0FFF_0000 + (y * 64 + x) * 4
```

The alpha byte must be `0xFF`. Examples: red `0xFFFF0000`, green `0xFF00FF00`, blue `0xFF0000FF`, black `0xFF000000`, white `0xFFFFFFFF`.

With the SDK: `write_pixel(x, y, 255, r, g, b)`.
