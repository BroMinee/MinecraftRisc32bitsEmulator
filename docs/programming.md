# Writing programs

[← Back to README](../README.md)

## 1. Create a program

A program is a folder of `Computer/data/computer/function/program/<name>/` containing `.c` and/or `.s` files. Every source file of the folder is compiled.

There is **no libc** (`-nostdlib`): use only the SDK below.

## 2. Use the SDK

The SDK is in `sdk/lib/`. Include its headers with the `lib/` prefix:

```c
#include "lib/stdio.h"
#include "lib/display.h"
```

| Header | Functions |
| ------ | --------- |
| `lib/stdio.h` | `my_printf`, `my_stdin`, `my_atoi`, `my_itoa` |
| `lib/display.h` | `init_display`, `write_pixel`, `draw_char`, `draw_string`, `flush_display`, `close_display` |
| `lib/input.h` | `get_keys`, `get_mouse`, `get_cursor_x`, `get_cursor_y` (+ `KEY_*` and `MOUSE_*` constants) |
| `lib/stdlib.h` | `malloc`, `calloc`, `free`, `abs`, `exit`, `qsort`, `bsearch` |
| `lib/string.h` | `memcpy`, `memset`, `strlen`, `strcmp`, `strcpy` |
| `lib/math.h` | `sqrtf`, `expf`, `sinf`, `cosf`, `powf`, `fabsf` |
| `lib/timer.h` | `get_cycles`, `get_time_of_day`, `stopwatch_start`, `stopwatch_cycles`, `stopwatch_seconds`, `stopwatch_lap` |

Only the SDK functions your program does not define itself are linked.

Examples:

```c
// Print to the Minecraft chat
my_printf("fibo(%u) = %u", n, res);

// Ask the player for a line of text (blocks until received)
char buf[252];
const char *input = my_stdin(buf, sizeof(buf));

// Draw a red pixel (alpha is 255, which means opaque)
write_pixel(x, y, 255, 255, 0, 0);

// Read the keyboard and the mouse inputs
if (get_keys() & KEY_JUMP) { /* ... */ }
if (get_mouse() & MOUSE_LEFT_CLICK) { /* ... */ }
```

To access the hardware directly, see the [hardware reference](hardware.md).

## 3. Debug on your PC (optional)

Compile your program with your local GCC, SDL2 and the `-DLOCAL` flag: the SDK then opens an SDL window for the display and reads the keyboard (WASD, space, shift, ctrl) and the mouse.

## 4. Compile for Minecraft

From the root of the repository:

```bash
PROG=<name> docker compose up
```

This runs `sdk/Makefile` then `generate_program_mcfunction.py <name>` in a Docker container:

1. **Compile** with `riscv32-unknown-linux-gnu-gcc -march=rv32imf -mabi=ilp32f -O3`, linked at address `0x0000` with the SDK (`sdk/lib/libsdk.a`).
2. **Write** next to the sources: `program.elf`, `program.lst` (disassembly), `program.bin`, `output_dump.txt`.
3. **Generate** the functions `computer:program/<name>/load` and `run`, and the [pre-decoded instructions](internals.md#pre-decoded-instructions-fast-path) in `computer:predecoded/<name>/`.

Options (environment variables):

| Variable | Default | Effect when set to `1` |
| -------- | ------- | ---------------------- |
| `NO_PREDECODE` | Unset: instructions are pre-decoded | Do not generate pre-decoded instructions |
| `SKIP_FLOAT_PRECOMPUTE` | Unset: float values are precomputed | Do not precompute the float value of each memory word: `load` is 2x smaller. Use it for programs without floats |

## 5. Run in Minecraft

Load the program:

```python
/reload
/function computer:program/<name>/load
```

Then choose how to run it:

| Command | Effect |
| ------- | ------ |
| `/function computer:cycle/run_until_end` | Run until the program ends (or 500000 cycles) |
| `/function computer:cycle/do_cycle` | Run one cycle (step by step) |
| `/function computer:cycle/do_n_cycles` | Run `_cycles_per_tick` cycles: call it every tick (e.g. repeating command block) |

`computer:program/<name>/run` does `load` + `run_until_end`.

`_cycles_per_tick` is measured once with `/function computer:debug/compute_speed`, see [First launch: calibrate the speed](../README.md#first-launch-calibrate-the-speed).

## 6. Errors and debug logs

### Errors

When the CPU meets something it cannot run (an [unsupported instruction](hardware.md#instruction-set), a float result that is [`inf` / `NaN`](hardware.md#limitations)...), it:

1. prints a red `[ERROR] - ...` message in the chat,
2. prints the CPU state (cycle, `pc`, registers),
3. sets `error` to `1` in the `stats` sidebar: the CPU stops, `do_cycle` and `do_n_cycles` do nothing anymore.

### Debug logs

Set `debug` to `1` to print a `[LOG] - ...` message in the chat for every executed instruction (`Running addi`...), every click and every [slow path](internals.md#pre-decoded-instructions-fast-path) cycle:

```python
/scoreboard players set debug stats 1
```

Do it after loading the program (loading sets it back to `0`), and use it with `do_cycle` rather than `run_until_end`: every cycle prints at least one line.
