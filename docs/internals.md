# Internals

[← Back to README](../README.md)

## Pre-decoded instructions (fast path)

Decoding an instruction at runtime (extracting opcode, registers and immediate with shifts and masks, then a dispatch tree) costs more than executing most instructions. Since the opcode never changes, `generate_program_mcfunction.py` decodes every instruction of the ELF `.text` section ahead of time (with `predecode.py`) and writes one function per PC address:

```python
# computer:predecoded/main/pc_0
# addi x2, x2, -896
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -896
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 4
return 1
```

Registers, immediate and next PC are hard-coded, so `cycle/do_cycle` makes a single macro call (`cycle/run_predecoded`) instead of fetch + decode + dispatch:

* **Fast path**: `computer:predecoded/<predecoded_prog>/pc_<pc>` exists, it executes the instruction.
* **Slow path**: there is no function for this PC (or pre-decoding is off), `cycle/slow_path` runs the original fetch + decode + dispatch. With `debug` on, it logs `Slow path at PC=... opcode=...`.

Set `NO_PREDECODE=1` when generating a program or the test suite to disable it (useful to compare both paths).

### Basic blocks

Calling one function per instruction still costs a macro call, the stdin check and the counter updates for each one. So `predecode.py` also cuts `.text` into basic blocks and writes one more function per block, `blk_<pc>`, named after the PC of its first instruction:

* A block ends after a branch, a `jal` or a `jalr`, or before an instruction that is the target of a branch or a `jal`. It holds at most 32 instructions, all pre-decoded (an instruction left to the slow path cuts the block). A block of 1 instruction is not written: `pc_<pc>` does the same.
* The PC is written only before an instruction that can stop the CPU (loads, stores...), so an error still shows the PC of the right instruction, and after the last instruction.
* `cycle stats`, `pc_predecoded_hit` and the `_n_cycles` budget are increased (decreased) once, by the length of the block.

`cycle/do_n_cycles` and `cycle/run_until_end` call `cycle/do_block`:

* **Block**: `blk_<pc>` exists and its length fits in what is left of `_n_cycles`, it runs the whole block. `_n_cycles` therefore never goes past its budget: the e2e tests run exactly the number of cycles they ask for.
* **Otherwise** (no block starts at this PC: `jalr` to the middle of a block, end of the budget...), it runs one instruction with `cycle/do_cycle`, pre-decoded (`pc_<pc>`) or not.

`cycle/do_cycle` still runs exactly one instruction (step by step).

After each store in the middle of a block, the block stops (`cycle/__internal/block_exit`) if the program asked for stdin (`0x0FFE_0600` set to `1`) or if the store overwrote the code (pre-decoding turned off): the rest of the block is not run, and its instructions are taken back from the counters.

The [clock](hardware.md#clock) read in the middle of a block is ahead by up to the number of instructions left in the block.

### Fast memory accesses (`lw`, `sw`, `flw`, `fsw`, `lb`, `lbu`, `lh`, `lhu`, `sb`, `sh`)

Pre-decoded code calls `instruction/fast/<name>` instead of `instruction/<name>` (`flw`: see below). When the address is a multiple of 4, outside the peripherals (`0x0FFE_0000 - 0x0FFF_FFFF`) and, for a store, outside the pre-decoded code, it reads or writes `computer:ram_<addr>` directly with a macro of one or two lines (`memory/__internal/fast_*`), without computing the byte offset and the word address. In every other case, or when the cell does not hold the value read (no `value` for `lw`, no `float_value` for `flw`), it calls `instruction/<name>`, so the result and the counters (`read`, `write`, `flw_cache_hit`...) are the same. Only the `Running lw` debug logs are not printed on the fast path.

Bytes and half-words use the word address (`_mem_addr` rounded down to a multiple of 4) and the same one-line read macro, then extract or replace the byte or half-word with a single `compute`. They have no peripheral test: a peripheral has no `value` in its cell, so it falls back to `instruction/<name>`, as does a cell holding only `float_value` or a store into the pre-decoded code.

`flw` is written in the block itself, with no test on the address: it sets `computer:alu result` to `"none"`, reads `float_value` of `computer:ram_<addr>` with the one-line macro and copies it into `f<rd>`. An unaligned address has no cell and a peripheral has no `float_value`, so `result` stays `"none"`: then `instruction/fast/flw_slow` runs `instruction/flw` and leaves the block (the rest of the block is given back to the counters, as after a store), or stops at this instruction on error. The fast path cannot fail, so it needs neither the error test nor the `pc` update before it. Only an `fsw` to a peripheral, which is not supported, followed by an `flw` at the same address would read the stored float instead of the peripheral.

The address itself (`x[rs1] + offset`) is computed in the pre-decoded code by one number provider; on int32 overflow, `memory/__internal/addr_overflow` wraps it as `alu/int/add` does.

The macros are kept as short as possible because the address changes at almost every call: they rarely hit the [macro cache](#macro-functions-and-their-cache), and each `$` line is parsed again on a miss.

## Float memory cache (`flw` hit / miss)

Each RAM word is a storage `computer:ram_<addr>` holding the word as an int in `value`. Float registers hold native floats, so `flw` would have to convert the int bits into a float (`alu/float/int_bits_to_float`) on every load, which is expensive.

To avoid it, a word can also hold `float_value`: the same 32 bits, already as a float.

| Operation | `value` (int) | `float_value` (float) |
| --------- | ------------- | --------------------- |
| Program `load` | Set | Set, unless `SKIP_FLOAT_PRECOMPUTE=1` or the word is `NaN` / infinite |
| `fsw` | Removed | Set |
| `sw`, `sh`, `sb` | Set | Removed (set to `0.0f` if the word is `0`, such as calloc) |
| `lw`, `lh`, `lb`... on a word with only `float_value` | Rebuilt from `float_value` | Removed |

When `flw` reads a word:

* **Hit**: `float_value` exists, it is returned as is. Counted in `flw_cache_hit`.
* **Miss**: no `float_value`, the int bits are converted. Counted in `flw_cache_miss`.

`fsw` is lazy the same way: it does not compute the int bits. They are only rebuilt (with `alu/float/float_to_raw_int_bits`) if an integer instruction reads the word later, counted in `int_load_from_float_cache`.

Many misses mean floats are mostly read from words written by integer instructions; many `int_load_from_float_cache` mean floats are often read back as ints.

The [random value and clock](hardware.md#random-value) have no cache: a `flw` on them always converts.

## Test suite

There are two suites:

| Suite | Tests | Sources | Generator |
| ----- | ----- | ------- | --------- |
| `ut` | Unit tests of the ALU functions | `tests_ut/` | `python3 generate_ut.py` |
| `e2e` | One small program per instruction / case | `tests_e2e/` | `python3 generate_test_suite.py` |

Generate them from the root of the repository, then run them in Minecraft:

```python
/reload
/function computer:tests/ut/testsuite
/function computer:tests/e2e/testsuite
```

Each e2e test has its own pre-decoded functions (`computer:predecoded/e2e/<test>/`).

The last line of the e2e suite, `[PREDECODE] - pc_predecoded_hit: X, pc_predecoded_miss: Y`, shows how many cycles ran on the fast and slow path. Generate with `NO_PREDECODE=1 python3 generate_test_suite.py` to test the slow path only.
