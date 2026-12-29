# Debugging and profiling with Sniffer

[← Back to README](../README.md)

[Sniffer](https://github.com/BroMinee/sniffer/tree/branch-for-computer) is a Fabric mod, fork of [mcbookshelf/sniffer](https://github.com/mcbookshelf/sniffer), that turns a running Minecraft game into a debugger for `.mcfunction` files. It is **optional**: the computer works without it.

It provides:

* **Breakpoints and stepping**: pause a function (`#!breakpoint` or from VS Code), step in / over / out, inspect scores and storages.
* **Logs and asserts** (`#!log`, `#!assert`): print values or check conditions without writing `tellraw`.
* **Profiler** (`/jvmtimer`, added by the fork): time spent in each function (calls, total, average, min, max).
* **Remote control** (added by the fork): websocket endpoints to drive the game from a script.

Lines starting with `#!` only run with Sniffer: without it, they are plain comments.

I use it for two scripts:

* `mc.py`: run commands and test suites from a terminal, and read the chat, usefull for repetitive tasks.
* `measure_perf.py`: profile the emulator.

## Why profile?

Each instruction is a datapack function whose cost has nothing to do with a real CPU: an `fsw` costs about 40 times an `addi`. The profiler shows which instructions your program spends its time in, so you can rewrite the code considering them.

**Example:** in `llama2`, `flw` was too expensive. The weights are now precomputed as floats when the program is loaded (see the [float memory cache](internals.md#float-memory-cache-flw-hit--miss)): `flw` is 4.5 times faster, and each token generation is about 26% faster.

## Setup

Install Sniffer by following [its README](https://github.com/BroMinee/sniffer/tree/branch-for-computer#quickstart), with the jar of the `branch-for-computer` branch. The scripts also need:

```bash
pip install websockets
```

## Run commands from a terminal: `mc.py`

From the `datapacks/` directory, with the world open:

| Command | Effect |
| ------- | ------ |
| `python3 mc.py ut` | Run the unit test suite |
| `python3 mc.py testsuite` | Run the e2e test suite |
| `python3 mc.py test <name>` | Run a single e2e test (e.g. `fmin.s`) |
| `python3 mc.py generate` | Regenerate the e2e tests |
| `python3 mc.py generate ut` | Regenerate the unit tests |
| `python3 mc.py generate testsuite` | Regenerate the e2e tests, then run them |
| `python3 mc.py generate ut ut` | Regenerate the unit tests, then run them |
| `python3 mc.py "<command>" ...` | Send any command(s), e.g. `"function computer:program/mandelbrot/run"` |

Every run starts with a `/reload` and waits for the `Hello World!` message of the datapack. It then prints the chat until it stays silent for 7 seconds. For the test suites, it ends with the list of failed tests and a `Passed / Failed / Total` summary.

## Profile: `measure_perf.py`

### 1. Measure

With Sniffer, `load.mcfunction` starts profiling the `computer` namespace (`#!jvmtimer profile start computer`): every function call is timed, including the sub-functions it calls.

In game:

```python
/jvmtimer profile reset computer
```

Timers are kept across `/reload`: always reset them before a new measurement.

### 2. Generate the report

From the `datapacks/` directory:

```bash
python3 measure_perf.py
```

It reads the timers through the Sniffer debugger endpoint, writes `perf_report.md`, then resets the timers. **VS Code must not be connected to Sniffer**.

| Option | Effect |
| ------ | ------ |
| `python3 measure_perf.py computer:instruction/flw computer:instruction/fsw` | Keep only these functions in the report |
| `NAMESPACE=<namespace>` | Profile another namespace (default: `computer`) |
| `SNIFFER_DAP_URL=<url>` | Sniffer endpoint (default: `ws://localhost:25599/dap`) |

### 3. Theoretical maximum: Java shortcuts (`##!`)

Some datapack lines start with `##!`. They are shortcuts that delegate a computation to Java (`compute-java`) instead of the ALU functions of the datapack. By default they are ignored, by Minecraft and by Sniffer, so the emulator runs exactly as in vanilla (with a little overhead of fabric).

To enable them:

```mcfunction
/debugsyntax ##! enable
```

This removes the cost of computations the datapack is forced to do with commands, and shows roughly the **theoretical maximum** speed the emulator could reach without this overhead. Disable them (`/debugsyntax ##! disable`).
