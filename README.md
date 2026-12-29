# Minecraft RISC-V Computer

A **32-bit RISC-V computer (`RV32IMF`) running inside Minecraft**, built only with datapack vanilla functions.

Programs are written in C or RISC-V assembly, cross-compiled with GCC, then converted into Minecraft functions that the in-game CPU emulator executes.

- 64 x 64 pixel display with 24-bit colors
- Keyboard, mouse, chat input/output and 7-segment displays, mapped in memory
- A small C SDK (display, input, printf, malloc, string, math)
- About 1500 instructions per second (depending on your PC)

**Why?** Why not.

## Requirements

* Minecraft `26.3`
* Docker and Docker Compose (cross-compilation)
* Python 3
* **Optional**: GCC and SDL2 to debug your programs on your PC

## First launch: calibrate the speed

When the datapack is loaded, a message in the chat asks you to run:

```python
/function computer:debug/compute_speed
```

**Do it once**: the result is saved in the world, and the message stops appearing.

It runs a benchmark program (about 1 minute, the game is frozen meanwhile) and measures how many cycles your PC can execute per second. From this, it stores in the `_cycles_per_tick` scoreboard the number of cycles that fit in one game tick (1/20 s).

This is what `/function computer:cycle/do_n_cycles` uses: called every tick (e.g. from a repeating command block), it runs the CPU at theorically full speed of your PC while the game keeps running. This is the mode to use for interactive programs such as `snake`, `pong`, etc.

Run it before loading your program: the benchmark overwrites the program in memory.

## Quick start

1. Write a program in `datapacks/Computer/data/computer/function/program/<name>/` (e.g. `main.c`).
2. Compile it:
   ```bash
   cd datapacks
   PROG=<name> docker compose up
   ```
3. Load and run it in Minecraft:
   ```python
   /reload
   /function computer:program/<name>/run
   ```

Example programs are already in `program/`: `hello_world`, `mandelbrot`, `snake`, `pong`, `llama2`...

Refer to [Documentation](#documentation) for more details.

## Large programs: clean the RAM before reopening the world

Each RAM word is an NBT storage (`computer:ram_<addr>`), saved with the world in `data/computer/command_storage.dat`. A large program like `llama2` fills hundreds of thousands of them, which makes this file huge.

A `/reload` is fine. But reopening the world loads this whole file at once: the RAM usage of the game spikes and it crashes.

**Before reopening the world, delete the `data/computer/` folder** (with the world closed). It only holds the state of the computer nbt storage: reload your program afterwards. The speed calibration (`_cycles_per_tick`) is a scoreboard and is kept.

## Documentation

| Document | Content |
| -------- | ------- |
| [Writing programs](docs/programming.md) | SDK, compilation, running a program in Minecraft |
| [Hardware reference](docs/hardware.md) | Instruction set, memory map, display, peripherals |
| [Internals](docs/internals.md) | Pre-decoded instructions (fast path), test suite |
| [Debugging and profiling](docs/debugging.md) | Sniffer mod (optional): run commands from a terminal, profile and optimize your program from the emulator |
