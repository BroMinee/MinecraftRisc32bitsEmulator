# Performance Report

## Emulated CPU

- Instructions executed (`cycle stats`): **76 005**
- CPU time (`cycle/run_until_end`): **1808.298ms**
- Per instruction: **23.792μs**
- Throughput: **42 031 instructions/s**

`cycle stats` counts the instructions since the last start of the CPU: run this script right after the program, before it is started again.

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 11094.520ms · 453 364 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| reset | 1 | 45.757ms | 45.757ms | 45.757ms | 45.757ms | ░░░░░░░░░░ 0.4% |
| tick | 112 | 38.785ms | 346.297μs | 127.006μs | 949.168μs | ░░░░░░░░░░ 0.3% |
| look_hit | 112 | 8.833ms | 78.868μs | 15.318μs | 142.225μs | ░░░░░░░░░░ 0.1% |

<details open>
<summary><b>cycle</b> — ████▉░░░░░ 49.1% · 5442.677ms · 36 120 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| run_until_end | 1 | 1808.298ms | 1808.298ms | 1808.298ms | 1808.298ms | █▋░░░░░░░░ 16.3% |
| do_block | 11 002 | 1794.590ms | 163.115μs | 6.081μs | 35.996ms | █▋░░░░░░░░ 16.2% |
| run_block | 11 002 | 1656.669ms | 150.579μs | 0.591μs | 35.992ms | █▌░░░░░░░░ 14.9% |
| do_cycle | 7 001 | 98.967ms | 14.136μs | 3.417μs | 111.828μs | ▏░░░░░░░░░ 0.9% |
| run_predecoded | 7 001 | 77.893ms | 11.126μs | 1.112μs | 107.581μs | ▏░░░░░░░░░ 0.7% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.1% · 6.182ms · 112 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 112 | 6.182ms | 55.193μs | 11.151μs | 103.854μs | ░░░░░░░░░░ 0.1% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 78.466μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 78.466μs | 78.466μs | 78.466μs | 78.466μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>alu</b> — █▉░░░░░░░░ 18.7% · 2077.839ms · 293 013 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — █▋░░░░░░░░ 15.9% · 1762.579ms · 71 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| div_rem_unsigned | 2 000 | 562.204ms | 281.102μs | 229.227μs | 35.074ms | ▌░░░░░░░░░ 5.1% |
| divu | 1 000 | 301.289ms | 301.289μs | 232.192μs | 35.075ms | ▎░░░░░░░░░ 2.7% |
| remu | 1 000 | 265.133ms | 265.133μs | 231.621μs | 666.872μs | ▎░░░░░░░░░ 2.4% |
| mask_low_bits | 5 000 | 137.230ms | 27.446μs | 21.971μs | 114.053μs | ▏░░░░░░░░░ 1.2% |
| mod_pow2 | 5 000 | 94.508ms | 18.902μs | 14.948μs | 83.936μs | ▏░░░░░░░░░ 0.9% |
| shr_u | 2 000 | 82.472ms | 41.236μs | 29.946μs | 142.025μs | ▏░░░░░░░░░ 0.7% |
| bitwise_op | 6 000 | 73.127ms | 12.188μs | 6.803μs | 110.265μs | ▏░░░░░░░░░ 0.7% |
| xor | 2 000 | 31.918ms | 15.959μs | 11.301μs | 113.151μs | ░░░░░░░░░░ 0.3% |
| hw_sub | 6 000 | 30.564ms | 5.094μs | 3.727μs | 31.549μs | ░░░░░░░░░░ 0.3% |
| hw_div | 9 001 | 26.820ms | 2.980μs | 2.384μs | 21.570μs | ░░░░░░░░░░ 0.2% |
| or | 2 000 | 26.416ms | 13.208μs | 10.069μs | 83.375μs | ░░░░░░░░░░ 0.2% |
| hw_mul | 7 001 | 26.308ms | 3.758μs | 2.274μs | 26.689μs | ░░░░░░░░░░ 0.2% |
| low31 | 7 001 | 25.525ms | 3.646μs | 2.905μs | 20.247μs | ░░░░░░░░░░ 0.2% |
| rem | 1 000 | 21.128ms | 21.128μs | 17.363μs | 89.777μs | ░░░░░░░░░░ 0.2% |
| clear_bit0 | 1 001 | 20.753ms | 20.733μs | 16.611μs | 60.022μs | ░░░░░░░░░░ 0.2% |
| and | 2 000 | 18.842ms | 9.421μs | 7.334μs | 43.721μs | ░░░░░░░░░░ 0.2% |
| compare_unsigned | 4 000 | 8.047ms | 2.012μs | 1.463μs | 12.213μs | ░░░░░░░░░░ 0.1% |
| div | 1 000 | 4.508ms | 4.508μs | 3.556μs | 19.406μs | ░░░░░░░░░░ 0.0% |
| pow2 | 6 000 | 4.034ms | 0.672μs | 0.501μs | 5.801μs | ░░░░░░░░░░ 0.0% |
| add | 1 001 | 1.753ms | 1.751μs | 1.082μs | 10.860μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — ▎░░░░░░░░░ 2.4% · 262.651ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_round_to_int | 2 000 | 59.165ms | 29.583μs | 23.383μs | 135.692μs | ░░░░░░░░░░ 0.5% |
| float_to_unsigned_int | 1 000 | 53.321ms | 53.321μs | 45.104μs | 154.788μs | ░░░░░░░░░░ 0.5% |
| float_sub | 7 000 | 24.242ms | 3.463μs | 2.624μs | 20.619μs | ░░░░░░░░░░ 0.2% |
| float_to_raw_int_bits | 2 000 | 21.245ms | 10.623μs | 7.514μs | 73.477μs | ░░░░░░░░░░ 0.2% |
| float_add | 5 000 | 17.173ms | 3.435μs | 2.695μs | 25.087μs | ░░░░░░░░░░ 0.2% |
| float_mul | 5 000 | 16.335ms | 3.267μs | 2.595μs | 17.853μs | ░░░░░░░░░░ 0.1% |
| float_to_int_trunc | 5 000 | 13.944ms | 2.789μs | 2.234μs | 15.469μs | ░░░░░░░░░░ 0.1% |
| float_to_raw_int_bits_normal | 2 000 | 11.237ms | 5.618μs | 3.938μs | 43.651μs | ░░░░░░░░░░ 0.1% |
| float_floor | 4 000 | 10.986ms | 2.747μs | 2.214μs | 15.409μs | ░░░░░░░░░░ 0.1% |
| int_to_float | 4 000 | 9.443ms | 2.361μs | 1.813μs | 11.040μs | ░░░░░░░░░░ 0.1% |
| float_to_raw_int_bits_highbit | 2 000 | 7.215ms | 3.607μs | 2.685μs | 27.041μs | ░░░░░░░░░░ 0.1% |
| float_neg | 2 000 | 5.886ms | 2.943μs | 2.324μs | 38.853μs | ░░░░░░░░░░ 0.1% |
| unsigned_int_to_float | 1 000 | 5.606ms | 5.606μs | 4.499μs | 18.995μs | ░░░░░░░░░░ 0.1% |
| float_div | 1 000 | 3.973ms | 3.973μs | 2.915μs | 16.831μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float | 1 000 | 2.877ms | 2.877μs | 1.914μs | 13.705μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ░░░░░░░░░░ 0.5% · 52.609ms · 178 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 89 004 | 27.239ms | 0.306μs | 0.220μs | 6.723μs | ░░░░░░░░░░ 0.2% |
| push | 89 004 | 25.370ms | 0.285μs | 0.220μs | 6.482μs | ░░░░░░░░░░ 0.2% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▋░░░░░░░░ 16.7% · 1854.208ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 1854.208ms | 1854.208ms | 1854.208ms | 1854.208ms | █▋░░░░░░░░ 16.7% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 14.0% · 1555.494ms · 61 001 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| divu | 1 000 | 310.003ms | 310.003μs | 239.737μs | 35.083ms | ▎░░░░░░░░░ 2.8% |
| remu | 1 000 | 274.238ms | 274.238μs | 238.905μs | 690.456μs | ▎░░░░░░░░░ 2.5% |
| fclass.s | 1 000 | 191.484ms | 191.484μs | 161.461μs | 510.841μs | ▏░░░░░░░░░ 1.7% |
| fcvt.wu.s | 1 000 | 62.164ms | 62.164μs | 52.437μs | 178.683μs | ░░░░░░░░░░ 0.6% |
| fcvt.w.s | 1 000 | 52.057ms | 52.057μs | 42.208μs | 205.312μs | ░░░░░░░░░░ 0.5% |
| jalr | 1 001 | 32.652ms | 32.619μs | 23.724μs | 97.933μs | ░░░░░░░░░░ 0.3% |
| rem | 1 000 | 32.151ms | 32.151μs | 25.007μs | 204.291μs | ░░░░░░░░░░ 0.3% |
| xori | 1 000 | 26.536ms | 26.536μs | 20.207μs | 126.295μs | ░░░░░░░░░░ 0.2% |
| ori | 1 000 | 22.715ms | 22.715μs | 17.723μs | 99.165μs | ░░░░░░░░░░ 0.2% |
| xor | 1 000 | 22.044ms | 22.044μs | 18.144μs | 101.679μs | ░░░░░░░░░░ 0.2% |
| or | 1 000 | 20.646ms | 20.646μs | 16.952μs | 65.021μs | ░░░░░░░░░░ 0.2% |
| fmv.x.w | 1 000 | 20.377ms | 20.377μs | 15.299μs | 99.335μs | ░░░░░░░░░░ 0.2% |
| fnmsub | 1 000 | 19.605ms | 19.605μs | 16.150μs | 61.885μs | ░░░░░░░░░░ 0.2% |
| andi | 1 000 | 18.699ms | 18.699μs | 14.857μs | 73.267μs | ░░░░░░░░░░ 0.2% |
| fnmadd | 1 000 | 18.600ms | 18.600μs | 15.869μs | 56.155μs | ░░░░░░░░░░ 0.2% |
| and | 1 000 | 17.778ms | 17.778μs | 14.396μs | 85.519μs | ░░░░░░░░░░ 0.2% |
| fadd.s | 1 000 | 16.875ms | 16.875μs | 11.862μs | 84.557μs | ░░░░░░░░░░ 0.2% |
| fmadd | 1 000 | 16.121ms | 16.121μs | 13.305μs | 46.096μs | ░░░░░░░░░░ 0.1% |
| fmsub | 1 000 | 15.705ms | 15.705μs | 12.975μs | 55.484μs | ░░░░░░░░░░ 0.1% |
| bltu | 1 000 | 14.941ms | 14.941μs | 10.730μs | 69.159μs | ░░░░░░░░░░ 0.1% |
| fcvt.s.wu | 1 000 | 13.666ms | 13.666μs | 11.121μs | 39.854μs | ░░░░░░░░░░ 0.1% |
| fsub.s | 1 000 | 12.836ms | 12.836μs | 10.169μs | 54.642μs | ░░░░░░░░░░ 0.1% |
| div | 1 000 | 12.696ms | 12.696μs | 10.420μs | 42.459μs | ░░░░░░░░░░ 0.1% |
| fdiv.s | 1 000 | 12.630ms | 12.630μs | 9.898μs | 45.746μs | ░░░░░░░░░░ 0.1% |
| fmul.s | 1 000 | 12.510ms | 12.510μs | 9.999μs | 54.932μs | ░░░░░░░░░░ 0.1% |
| bgeu | 1 000 | 12.408ms | 12.408μs | 9.317μs | 50.224μs | ░░░░░░░░░░ 0.1% |
| sltiu | 1 000 | 11.575ms | 11.575μs | 9.297μs | 55.543μs | ░░░░░░░░░░ 0.1% |
| sltu | 1 000 | 11.009ms | 11.009μs | 9.147μs | 37.681μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 10.938ms | 10.938μs | 8.436μs | 50.024μs | ░░░░░░░░░░ 0.1% |
| fcvt.s.w | 1 000 | 10.267ms | 10.267μs | 8.355μs | 38.552μs | ░░░░░░░░░░ 0.1% |
| mulhu | 1 000 | 10.152ms | 10.152μs | 8.205μs | 52.948μs | ░░░░░░░░░░ 0.1% |
| slti | 1 000 | 10.034ms | 10.034μs | 7.313μs | 135.312μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 9.671ms | 9.671μs | 7.494μs | 64.991μs | ░░░░░░░░░░ 0.1% |
| mulhsu | 1 000 | 9.586ms | 9.586μs | 7.895μs | 32.761μs | ░░░░░░░░░░ 0.1% |
| fmin.s | 1 000 | 9.472ms | 9.472μs | 7.344μs | 42.449μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 9.411ms | 9.411μs | 7.444μs | 37.199μs | ░░░░░░░░░░ 0.1% |
| flt.s | 1 000 | 9.381ms | 9.381μs | 7.414μs | 34.915μs | ░░░░░░░░░░ 0.1% |
| fmax.s | 1 000 | 9.161ms | 9.161μs | 7.353μs | 39.363μs | ░░░░░░░░░░ 0.1% |
| feq.s | 1 000 | 9.159ms | 9.159μs | 7.163μs | 40.446μs | ░░░░░░░░░░ 0.1% |
| mulh | 1 000 | 9.026ms | 9.026μs | 7.324μs | 25.899μs | ░░░░░░░░░░ 0.1% |
| fsgnjx.s | 1 000 | 9.023ms | 9.023μs | 7.374μs | 38.051μs | ░░░░░░░░░░ 0.1% |
| fle.s | 1 000 | 8.987ms | 8.987μs | 7.123μs | 39.663μs | ░░░░░░░░░░ 0.1% |
| fsgnj.s | 1 000 | 8.744ms | 8.744μs | 6.893μs | 51.246μs | ░░░░░░░░░░ 0.1% |
| fsgnjn.s | 1 000 | 8.594ms | 8.594μs | 6.692μs | 78.276μs | ░░░░░░░░░░ 0.1% |
| mul | 1 000 | 8.538ms | 8.538μs | 6.732μs | 38.682μs | ░░░░░░░░░░ 0.1% |
| slt | 1 000 | 8.426ms | 8.426μs | 6.803μs | 23.654μs | ░░░░░░░░░░ 0.1% |
| sra | 1 000 | 8.348ms | 8.348μs | 6.712μs | 60.743μs | ░░░░░░░░░░ 0.1% |

<details open>
<summary><b>fast</b> — ▏░░░░░░░░░ 0.7% · 73.855ms · 14 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| flw | 4 000 | 16.341ms | 4.085μs | 2.535μs | 29.285μs | ░░░░░░░░░░ 0.1% |
| sh | 1 000 | 11.325ms | 11.325μs | 7.614μs | 77.925μs | ░░░░░░░░░░ 0.1% |
| sb | 1 000 | 9.599ms | 9.599μs | 7.173μs | 31.849μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 8.342ms | 4.171μs | 2.685μs | 19.777μs | ░░░░░░░░░░ 0.1% |
| sw | 1 000 | 6.414ms | 6.414μs | 4.078μs | 50.454μs | ░░░░░░░░░░ 0.1% |
| fsw | 1 000 | 5.304ms | 5.304μs | 3.125μs | 21.800μs | ░░░░░░░░░░ 0.0% |
| lh | 1 000 | 4.460ms | 4.460μs | 3.085μs | 13.626μs | ░░░░░░░░░░ 0.0% |
| lb | 1 000 | 4.118ms | 4.118μs | 2.816μs | 14.497μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 4.037ms | 4.037μs | 2.786μs | 20.528μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 3.915ms | 3.915μs | 2.635μs | 14.958μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.4% · 47.365ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 44.899ms | 44.899ms | 44.899ms | 44.899ms | ░░░░░░░░░░ 0.4% |
| build_frame | 1 | 1.436ms | 1.436ms | 1.436ms | 1.436ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.030ms | 1.030ms | 1.030ms | 1.030ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.1% · 12.890ms · 47 001 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 47 001 | 12.890ms | 0.274μs | 0.210μs | 4.929μs | ░░░░░░░░░░ 0.1% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.1% · 10.670ms · 16 000 calls</summary>
<blockquote>
<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 10.670ms · 16 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fast_read_word_aligned | 6 000 | 2.630ms | 0.438μs | 0.300μs | 5.289μs | ░░░░░░░░░░ 0.0% |
| fast_read_word_float | 4 000 | 2.370ms | 0.593μs | 0.330μs | 4.368μs | ░░░░░░░░░░ 0.0% |
| fast_write_word_aligned | 2 000 | 2.112ms | 1.056μs | 0.771μs | 6.552μs | ░░░░░░░░░░ 0.0% |
| fast_write_word_float | 1 000 | 1.377ms | 1.377μs | 0.831μs | 6.142μs | ░░░░░░░░░░ 0.0% |
| fast_write_word | 1 000 | 1.261ms | 1.261μs | 0.842μs | 12.202μs | ░░░░░░░░░░ 0.0% |
| fast_read_word | 2 000 | 919.205μs | 0.460μs | 0.320μs | 4.799μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 1854.208ms | 1854.208ms | 1854.208ms | 1854.208ms |
| computer:cycle/run_until_end | 1 | 1808.298ms | 1808.298ms | 1808.298ms | 1808.298ms |
| computer:reset | 1 | 45.757ms | 45.757ms | 45.757ms | 45.757ms |
| computer:screen/init_screen | 1 | 44.899ms | 44.899ms | 44.899ms | 44.899ms |
| computer:screen/build_frame | 1 | 1.436ms | 1.436ms | 1.436ms | 1.436ms |
| computer:screen/build_floor | 1 | 1.030ms | 1.030ms | 1.030ms | 1.030ms |
| computer:tick | 112 | 38.785ms | 346.297μs | 127.006μs | 949.168μs |
| computer:instruction/divu | 1000 | 310.003ms | 310.003μs | 239.737μs | 35.083ms |
| computer:alu/int/divu | 1000 | 301.289ms | 301.289μs | 232.192μs | 35.075ms |
| computer:alu/int/div_rem_unsigned | 2000 | 562.204ms | 281.102μs | 229.227μs | 35.074ms |
| computer:instruction/remu | 1000 | 274.238ms | 274.238μs | 238.905μs | 690.456μs |
| computer:alu/int/remu | 1000 | 265.133ms | 265.133μs | 231.621μs | 666.872μs |
| computer:instruction/fclass.s | 1000 | 191.484ms | 191.484μs | 161.461μs | 510.841μs |
| computer:cycle/do_block | 11002 | 1794.590ms | 163.115μs | 6.081μs | 35.996ms |
| computer:cycle/run_block | 11002 | 1656.669ms | 150.579μs | 0.591μs | 35.992ms |
| computer:look_hit | 112 | 8.833ms | 78.868μs | 15.318μs | 142.225μs |
| computer:cycle/stdout/init_ascii | 1 | 78.466μs | 78.466μs | 78.466μs | 78.466μs |
| computer:instruction/fcvt.wu.s | 1000 | 62.164ms | 62.164μs | 52.437μs | 178.683μs |
| computer:cycle/input/write_keys_to_memory | 112 | 6.182ms | 55.193μs | 11.151μs | 103.854μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 53.321ms | 53.321μs | 45.104μs | 154.788μs |
| computer:instruction/fcvt.w.s | 1000 | 52.057ms | 52.057μs | 42.208μs | 205.312μs |
| computer:alu/int/shr_u | 2000 | 82.472ms | 41.236μs | 29.946μs | 142.025μs |
| computer:instruction/jalr | 1001 | 32.652ms | 32.619μs | 23.724μs | 97.933μs |
| computer:instruction/rem | 1000 | 32.151ms | 32.151μs | 25.007μs | 204.291μs |
| computer:alu/float/float_round_to_int | 2000 | 59.165ms | 29.583μs | 23.383μs | 135.692μs |
| computer:alu/int/mask_low_bits | 5000 | 137.230ms | 27.446μs | 21.971μs | 114.053μs |
| computer:instruction/xori | 1000 | 26.536ms | 26.536μs | 20.207μs | 126.295μs |
| computer:instruction/ori | 1000 | 22.715ms | 22.715μs | 17.723μs | 99.165μs |
| computer:instruction/xor | 1000 | 22.044ms | 22.044μs | 18.144μs | 101.679μs |
| computer:alu/int/rem | 1000 | 21.128ms | 21.128μs | 17.363μs | 89.777μs |
| computer:alu/int/clear_bit0 | 1001 | 20.753ms | 20.733μs | 16.611μs | 60.022μs |
| computer:instruction/or | 1000 | 20.646ms | 20.646μs | 16.952μs | 65.021μs |
| computer:instruction/fmv.x.w | 1000 | 20.377ms | 20.377μs | 15.299μs | 99.335μs |
| computer:instruction/fnmsub | 1000 | 19.605ms | 19.605μs | 16.150μs | 61.885μs |
| computer:alu/int/mod_pow2 | 5000 | 94.508ms | 18.902μs | 14.948μs | 83.936μs |
| computer:instruction/andi | 1000 | 18.699ms | 18.699μs | 14.857μs | 73.267μs |
| computer:instruction/fnmadd | 1000 | 18.600ms | 18.600μs | 15.869μs | 56.155μs |
| computer:instruction/and | 1000 | 17.778ms | 17.778μs | 14.396μs | 85.519μs |
| computer:instruction/fadd.s | 1000 | 16.875ms | 16.875μs | 11.862μs | 84.557μs |
| computer:instruction/fmadd | 1000 | 16.121ms | 16.121μs | 13.305μs | 46.096μs |
| computer:alu/int/xor | 2000 | 31.918ms | 15.959μs | 11.301μs | 113.151μs |
| computer:instruction/fmsub | 1000 | 15.705ms | 15.705μs | 12.975μs | 55.484μs |
| computer:instruction/bltu | 1000 | 14.941ms | 14.941μs | 10.730μs | 69.159μs |
| computer:cycle/do_cycle | 7001 | 98.967ms | 14.136μs | 3.417μs | 111.828μs |
| computer:instruction/fcvt.s.wu | 1000 | 13.666ms | 13.666μs | 11.121μs | 39.854μs |
| computer:alu/int/or | 2000 | 26.416ms | 13.208μs | 10.069μs | 83.375μs |
| computer:instruction/fsub.s | 1000 | 12.836ms | 12.836μs | 10.169μs | 54.642μs |
| computer:instruction/div | 1000 | 12.696ms | 12.696μs | 10.420μs | 42.459μs |
| computer:instruction/fdiv.s | 1000 | 12.630ms | 12.630μs | 9.898μs | 45.746μs |
| computer:instruction/fmul.s | 1000 | 12.510ms | 12.510μs | 9.999μs | 54.932μs |
| computer:instruction/bgeu | 1000 | 12.408ms | 12.408μs | 9.317μs | 50.224μs |
| computer:alu/int/bitwise_op | 6000 | 73.127ms | 12.188μs | 6.803μs | 110.265μs |
| computer:instruction/sltiu | 1000 | 11.575ms | 11.575μs | 9.297μs | 55.543μs |
| computer:instruction/fast/sh | 1000 | 11.325ms | 11.325μs | 7.614μs | 77.925μs |
| computer:cycle/run_predecoded | 7001 | 77.893ms | 11.126μs | 1.112μs | 107.581μs |
| computer:instruction/sltu | 1000 | 11.009ms | 11.009μs | 9.147μs | 37.681μs |
| computer:instruction/fmv.w.x | 1000 | 10.938ms | 10.938μs | 8.436μs | 50.024μs |
| computer:alu/float/float_to_raw_int_bits | 2000 | 21.245ms | 10.623μs | 7.514μs | 73.477μs |
| computer:instruction/fcvt.s.w | 1000 | 10.267ms | 10.267μs | 8.355μs | 38.552μs |
| computer:instruction/mulhu | 1000 | 10.152ms | 10.152μs | 8.205μs | 52.948μs |
| computer:instruction/slti | 1000 | 10.034ms | 10.034μs | 7.313μs | 135.312μs |
| computer:instruction/srl | 1000 | 9.671ms | 9.671μs | 7.494μs | 64.991μs |
| computer:instruction/fast/sb | 1000 | 9.599ms | 9.599μs | 7.173μs | 31.849μs |
| computer:instruction/mulhsu | 1000 | 9.586ms | 9.586μs | 7.895μs | 32.761μs |
| computer:instruction/fmin.s | 1000 | 9.472ms | 9.472μs | 7.344μs | 42.449μs |
| computer:alu/int/and | 2000 | 18.842ms | 9.421μs | 7.334μs | 43.721μs |
| computer:instruction/sll | 1000 | 9.411ms | 9.411μs | 7.444μs | 37.199μs |
| computer:instruction/flt.s | 1000 | 9.381ms | 9.381μs | 7.414μs | 34.915μs |
| computer:instruction/fmax.s | 1000 | 9.161ms | 9.161μs | 7.353μs | 39.363μs |
| computer:instruction/feq.s | 1000 | 9.159ms | 9.159μs | 7.163μs | 40.446μs |
| computer:instruction/mulh | 1000 | 9.026ms | 9.026μs | 7.324μs | 25.899μs |
| computer:instruction/fsgnjx.s | 1000 | 9.023ms | 9.023μs | 7.374μs | 38.051μs |
| computer:instruction/fle.s | 1000 | 8.987ms | 8.987μs | 7.123μs | 39.663μs |
| computer:instruction/fsgnj.s | 1000 | 8.744ms | 8.744μs | 6.893μs | 51.246μs |
| computer:instruction/fsgnjn.s | 1000 | 8.594ms | 8.594μs | 6.692μs | 78.276μs |
| computer:instruction/mul | 1000 | 8.538ms | 8.538μs | 6.732μs | 38.682μs |
| computer:instruction/slt | 1000 | 8.426ms | 8.426μs | 6.803μs | 23.654μs |
| computer:instruction/sra | 1000 | 8.348ms | 8.348μs | 6.712μs | 60.743μs |
| computer:instruction/fast/sw | 1000 | 6.414ms | 6.414μs | 4.078μs | 50.454μs |
| computer:alu/float/float_to_raw_int_bits_normal | 2000 | 11.237ms | 5.618μs | 3.938μs | 43.651μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 5.606ms | 5.606μs | 4.499μs | 18.995μs |
| computer:instruction/fast/fsw | 1000 | 5.304ms | 5.304μs | 3.125μs | 21.800μs |
| computer:alu/int/hw_sub | 6000 | 30.564ms | 5.094μs | 3.727μs | 31.549μs |
| computer:alu/int/div | 1000 | 4.508ms | 4.508μs | 3.556μs | 19.406μs |
| computer:instruction/fast/lh | 1000 | 4.460ms | 4.460μs | 3.085μs | 13.626μs |
| computer:instruction/fast/lw | 2000 | 8.342ms | 4.171μs | 2.685μs | 19.777μs |
| computer:instruction/fast/lb | 1000 | 4.118ms | 4.118μs | 2.816μs | 14.497μs |
| computer:instruction/fast/flw | 4000 | 16.341ms | 4.085μs | 2.535μs | 29.285μs |
| computer:instruction/fast/lhu | 1000 | 4.037ms | 4.037μs | 2.786μs | 20.528μs |
| computer:alu/float/float_div | 1000 | 3.973ms | 3.973μs | 2.915μs | 16.831μs |
| computer:instruction/fast/lbu | 1000 | 3.915ms | 3.915μs | 2.635μs | 14.958μs |
| computer:alu/int/hw_mul | 7001 | 26.308ms | 3.758μs | 2.274μs | 26.689μs |
| computer:alu/int/low31 | 7001 | 25.525ms | 3.646μs | 2.905μs | 20.247μs |
| computer:alu/float/float_to_raw_int_bits_highbit | 2000 | 7.215ms | 3.607μs | 2.685μs | 27.041μs |
| computer:alu/float/float_sub | 7000 | 24.242ms | 3.463μs | 2.624μs | 20.619μs |
| computer:alu/float/float_add | 5000 | 17.173ms | 3.435μs | 2.695μs | 25.087μs |
| computer:alu/float/float_mul | 5000 | 16.335ms | 3.267μs | 2.595μs | 17.853μs |
| computer:alu/int/hw_div | 9001 | 26.820ms | 2.980μs | 2.384μs | 21.570μs |
| computer:alu/float/float_neg | 2000 | 5.886ms | 2.943μs | 2.324μs | 38.853μs |
| computer:alu/float/int_bits_to_float | 1000 | 2.877ms | 2.877μs | 1.914μs | 13.705μs |
| computer:alu/float/float_to_int_trunc | 5000 | 13.944ms | 2.789μs | 2.234μs | 15.469μs |
| computer:alu/float/float_floor | 4000 | 10.986ms | 2.747μs | 2.214μs | 15.409μs |
| computer:alu/float/int_to_float | 4000 | 9.443ms | 2.361μs | 1.813μs | 11.040μs |
| computer:alu/int/compare_unsigned | 4000 | 8.047ms | 2.012μs | 1.463μs | 12.213μs |
| computer:alu/int/add | 1001 | 1.753ms | 1.751μs | 1.082μs | 10.860μs |
| computer:memory/__internal/fast_write_word_float | 1000 | 1.377ms | 1.377μs | 0.831μs | 6.142μs |
| computer:memory/__internal/fast_write_word | 1000 | 1.261ms | 1.261μs | 0.842μs | 12.202μs |
| computer:memory/__internal/fast_write_word_aligned | 2000 | 2.112ms | 1.056μs | 0.771μs | 6.552μs |
| computer:alu/int/pow2 | 6000 | 4.034ms | 0.672μs | 0.501μs | 5.801μs |
| computer:memory/__internal/fast_read_word_float | 4000 | 2.370ms | 0.593μs | 0.330μs | 4.368μs |
| computer:memory/__internal/fast_read_word | 2000 | 919.205μs | 0.460μs | 0.320μs | 4.799μs |
| computer:memory/__internal/fast_read_word_aligned | 6000 | 2.630ms | 0.438μs | 0.300μs | 5.289μs |
| computer:alu/stack/pop | 89004 | 27.239ms | 0.306μs | 0.220μs | 6.723μs |
| computer:alu/stack/push | 89004 | 25.370ms | 0.285μs | 0.220μs | 6.482μs |
| computer:debug/print_log | 47001 | 12.890ms | 0.274μs | 0.210μs | 4.929μs |
