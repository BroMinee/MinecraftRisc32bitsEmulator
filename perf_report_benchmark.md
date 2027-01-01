# Performance Report

## Emulated CPU

- Instructions executed (`cycle stats`): **76 005**
- CPU time (`cycle/run_until_end`): **1767.772ms**
- Per instruction: **23.259μs**
- Throughput: **42 995 instructions/s**

`cycle stats` counts the instructions since the last start of the CPU: run this script right after the program, before it is started again.

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 10759.236ms · 373 396 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| tick | 120 | 45.677ms | 380.641μs | 223.731μs | 668.156μs | ░░░░░░░░░░ 0.4% |
| reset | 1 | 43.506ms | 43.506ms | 43.506ms | 43.506ms | ░░░░░░░░░░ 0.4% |
| look_hit | 120 | 11.490ms | 95.753μs | 41.886μs | 215.325μs | ░░░░░░░░░░ 0.1% |

<details open>
<summary><b>cycle</b> — █████░░░░░ 49.5% · 5328.056ms · 36 129 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| run_until_end | 1 | 1767.772ms | 1767.772ms | 1767.772ms | 1767.772ms | █▋░░░░░░░░ 16.4% |
| do_block | 11 002 | 1752.821ms | 159.318μs | 5.941μs | 35.230ms | █▋░░░░░░░░ 16.3% |
| run_block | 11 002 | 1603.984ms | 145.790μs | 0.530μs | 35.224ms | █▌░░░░░░░░ 14.9% |
| do_cycle | 7 001 | 108.791ms | 15.539μs | 3.506μs | 159.412μs | ▏░░░░░░░░░ 1.0% |
| run_predecoded | 7 001 | 86.593ms | 12.369μs | 1.282μs | 135.609μs | ▏░░░░░░░░░ 0.8% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.1% · 8.005ms · 120 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 120 | 8.005ms | 66.706μs | 30.847μs | 123.547μs | ░░░░░░░░░░ 0.1% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 54.179μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 54.179μs | 54.179μs | 54.179μs | 54.179μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>time</b> — ░░░░░░░░░░ 0.0% · 36.878μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| setup | 1 | 36.878μs | 36.878μs | 36.878μs | 36.878μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>alu</b> — █▉░░░░░░░░ 18.8% · 2022.036ms · 239 013 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — █▋░░░░░░░░ 16.2% · 1738.294ms · 65 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| div_rem_unsigned | 2 000 | 571.404ms | 285.702μs | 236.023μs | 552.904μs | ▌░░░░░░░░░ 5.3% |
| divu | 1 000 | 288.899ms | 288.899μs | 241.693μs | 554.147μs | ▎░░░░░░░░░ 2.7% |
| remu | 1 000 | 287.255ms | 287.255μs | 238.408μs | 547.014μs | ▎░░░░░░░░░ 2.7% |
| mask_low_bits | 5 000 | 149.627ms | 29.925μs | 23.152μs | 122.254μs | ▏░░░░░░░░░ 1.4% |
| mod_pow2 | 5 000 | 102.242ms | 20.448μs | 15.689μs | 82.521μs | ▏░░░░░░░░░ 1.0% |
| shr_u | 2 000 | 90.682ms | 45.341μs | 31.487μs | 149.074μs | ▏░░░░░░░░░ 0.8% |
| hw_sub | 6 000 | 32.817ms | 5.470μs | 3.847μs | 24.485μs | ░░░░░░░░░░ 0.3% |
| bitwise_op | 3 000 | 30.322ms | 10.107μs | 6.252μs | 71.701μs | ░░░░░░░░░░ 0.3% |
| hw_div | 9 001 | 28.822ms | 3.202μs | 2.464μs | 24.415μs | ░░░░░░░░░░ 0.3% |
| low31 | 7 001 | 28.474ms | 4.067μs | 3.036μs | 23.714μs | ░░░░░░░░░░ 0.3% |
| hw_mul | 7 001 | 28.425ms | 4.060μs | 2.404μs | 20.438μs | ░░░░░░░░░░ 0.3% |
| clear_bit0 | 1 001 | 23.654ms | 23.630μs | 17.453μs | 79.956μs | ░░░░░░░░░░ 0.2% |
| rem | 1 000 | 22.690ms | 22.690μs | 17.713μs | 61.613μs | ░░░░░░░░░░ 0.2% |
| xor | 1 000 | 12.612ms | 12.612μs | 7.744μs | 71.852μs | ░░░░░░░░░░ 0.1% |
| or | 1 000 | 10.411ms | 10.411μs | 6.953μs | 59.198μs | ░░░░░░░░░░ 0.1% |
| and | 1 000 | 9.810ms | 9.810μs | 6.813μs | 73.895μs | ░░░░░░░░░░ 0.1% |
| compare_unsigned | 4 000 | 8.859ms | 2.215μs | 1.523μs | 15.438μs | ░░░░░░░░░░ 0.1% |
| div | 1 000 | 5.299ms | 5.299μs | 3.767μs | 19.005μs | ░░░░░░░░░░ 0.0% |
| pow2 | 6 000 | 4.077ms | 0.680μs | 0.511μs | 4.608μs | ░░░░░░░░░░ 0.0% |
| add | 1 001 | 1.912ms | 1.911μs | 1.072μs | 10.329μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — ▎░░░░░░░░░ 2.2% · 236.158ms · 30 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_round_to_int | 2 000 | 66.313ms | 33.156μs | 24.284μs | 167.327μs | ░░░░░░░░░░ 0.6% |
| float_to_unsigned_int | 1 000 | 58.438ms | 58.438μs | 46.936μs | 152.980μs | ░░░░░░░░░░ 0.5% |
| float_to_raw_int_bits | 2 000 | 22.117ms | 11.058μs | 7.815μs | 74.547μs | ░░░░░░░░░░ 0.2% |
| float_sub | 4 000 | 16.118ms | 4.030μs | 2.765μs | 24.865μs | ░░░░░░░░░░ 0.1% |
| float_to_int_trunc | 5 000 | 14.948ms | 2.990μs | 2.294μs | 58.778μs | ░░░░░░░░░░ 0.1% |
| float_floor | 4 000 | 11.862ms | 2.966μs | 2.285μs | 18.624μs | ░░░░░░░░░░ 0.1% |
| float_to_raw_int_bits_normal | 2 000 | 11.372ms | 5.686μs | 4.047μs | 41.927μs | ░░░░░░░░░░ 0.1% |
| int_to_float | 4 000 | 10.565ms | 2.641μs | 1.863μs | 25.957μs | ░░░░░░░░░░ 0.1% |
| float_add | 2 000 | 7.620ms | 3.810μs | 2.805μs | 23.914μs | ░░░░░░░░░░ 0.1% |
| float_to_raw_int_bits_highbit | 2 000 | 7.441ms | 3.721μs | 2.795μs | 25.537μs | ░░░░░░░░░░ 0.1% |
| unsigned_int_to_float | 1 000 | 6.103ms | 6.103μs | 4.698μs | 21.509μs | ░░░░░░░░░░ 0.1% |
| int_bits_to_float | 1 000 | 3.262ms | 3.262μs | 1.924μs | 13.625μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ░░░░░░░░░░ 0.4% · 47.585ms · 144 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 72 004 | 23.931ms | 0.332μs | 0.230μs | 19.025μs | ░░░░░░░░░░ 0.2% |
| push | 72 004 | 23.653ms | 0.329μs | 0.250μs | 18.554μs | ░░░░░░░░░░ 0.2% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▋░░░░░░░░ 16.8% · 1811.405ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 1811.405ms | 1811.405ms | 1811.405ms | 1811.405ms | █▋░░░░░░░░ 16.8% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.3% · 1429.861ms · 46 002 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| divu | 1 000 | 298.491ms | 298.491μs | 249.217μs | 568.223μs | ▎░░░░░░░░░ 2.8% |
| remu | 1 000 | 297.021ms | 297.021μs | 245.691μs | 572.620μs | ▎░░░░░░░░░ 2.8% |
| fclass.s | 1 000 | 209.918ms | 209.918μs | 169.932μs | 506.590μs | ▎░░░░░░░░░ 2.0% |
| fcvt.wu.s | 1 000 | 68.417ms | 68.417μs | 54.119μs | 211.538μs | ▏░░░░░░░░░ 0.6% |
| fcvt.w.s | 1 000 | 59.370ms | 59.370μs | 44.531μs | 245.471μs | ░░░░░░░░░░ 0.6% |
| jalr | 1 001 | 36.756ms | 36.719μs | 22.151μs | 119.800μs | ░░░░░░░░░░ 0.3% |
| rem | 1 000 | 34.933ms | 34.933μs | 25.326μs | 134.697μs | ░░░░░░░░░░ 0.3% |
| xori | 1 000 | 21.936ms | 21.936μs | 14.887μs | 93.001μs | ░░░░░░░░░░ 0.2% |
| fmv.x.w | 1 000 | 21.705ms | 21.705μs | 15.779μs | 115.893μs | ░░░░░░░░░░ 0.2% |
| ori | 1 000 | 19.691ms | 19.691μs | 14.036μs | 82.982μs | ░░░░░░░░░░ 0.2% |
| andi | 1 000 | 19.504ms | 19.504μs | 14.066μs | 102.288μs | ░░░░░░░░░░ 0.2% |
| bltu | 1 000 | 16.358ms | 16.358μs | 10.830μs | 76.019μs | ░░░░░░░░░░ 0.2% |
| fcvt.s.wu | 1 000 | 14.970ms | 14.970μs | 11.430μs | 63.677μs | ░░░░░░░░░░ 0.1% |
| div | 1 000 | 14.039ms | 14.039μs | 10.639μs | 39.532μs | ░░░░░░░░░░ 0.1% |
| fsgnj.s | 1 000 | 13.842ms | 13.842μs | 8.586μs | 321.881μs | ░░░░░░░░░░ 0.1% |
| bgeu | 1 000 | 13.174ms | 13.174μs | 9.527μs | 44.802μs | ░░░░░░░░░░ 0.1% |
| sltu | 1 000 | 12.664ms | 12.664μs | 9.307μs | 47.377μs | ░░░░░░░░░░ 0.1% |
| sltiu | 1 000 | 12.611ms | 12.611μs | 9.378μs | 47.247μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 11.950ms | 11.950μs | 8.565μs | 81.099μs | ░░░░░░░░░░ 0.1% |
| fcvt.s.w | 1 000 | 11.308ms | 11.308μs | 8.495μs | 59.820μs | ░░░░░░░░░░ 0.1% |
| slti | 1 000 | 10.971ms | 10.971μs | 7.514μs | 139.255μs | ░░░░░░░░░░ 0.1% |
| mulhu | 1 000 | 10.771ms | 10.771μs | 8.275μs | 33.080μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 10.295ms | 10.295μs | 7.564μs | 37.679μs | ░░░░░░░░░░ 0.1% |
| mulhsu | 1 000 | 10.290ms | 10.290μs | 7.955μs | 59.839μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 10.265ms | 10.265μs | 7.534μs | 43.590μs | ░░░░░░░░░░ 0.1% |
| flt.s | 1 000 | 10.090ms | 10.090μs | 7.704μs | 50.081μs | ░░░░░░░░░░ 0.1% |
| fmax.s | 1 000 | 9.993ms | 9.993μs | 7.564μs | 45.543μs | ░░░░░░░░░░ 0.1% |
| fmin.s | 1 000 | 9.922ms | 9.922μs | 7.424μs | 46.655μs | ░░░░░░░░░░ 0.1% |
| mulh | 1 000 | 9.899ms | 9.899μs | 7.404μs | 73.345μs | ░░░░░░░░░░ 0.1% |
| fle.s | 1 000 | 9.774ms | 9.774μs | 7.304μs | 39.853μs | ░░░░░░░░░░ 0.1% |
| slt | 1 000 | 9.718ms | 9.718μs | 7.003μs | 51.104μs | ░░░░░░░░░░ 0.1% |
| fsgnjn.s | 1 000 | 9.703ms | 9.703μs | 6.993μs | 64.559μs | ░░░░░░░░░░ 0.1% |
| fsgnjx.s | 1 000 | 9.606ms | 9.606μs | 7.303μs | 79.105μs | ░░░░░░░░░░ 0.1% |
| feq.s | 1 000 | 9.385ms | 9.385μs | 7.203μs | 42.648μs | ░░░░░░░░░░ 0.1% |
| mul | 1 000 | 9.313ms | 9.313μs | 6.812μs | 46.746μs | ░░░░░░░░░░ 0.1% |
| sra | 1 000 | 8.665ms | 8.665μs | 6.702μs | 37.028μs | ░░░░░░░░░░ 0.1% |
| sh | 1 | 105.023μs | 105.023μs | 105.023μs | 105.023μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>fast</b> — ░░░░░░░░░░ 0.6% · 62.439ms · 10 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| sh | 1 000 | 12.872ms | 12.872μs | 8.084μs | 141.569μs | ░░░░░░░░░░ 0.1% |
| sb | 1 000 | 10.811ms | 10.811μs | 7.363μs | 314.046μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 8.989ms | 4.495μs | 2.765μs | 29.314μs | ░░░░░░░░░░ 0.1% |
| sw | 1 000 | 6.782ms | 6.782μs | 4.227μs | 45.674μs | ░░░░░░░░░░ 0.1% |
| fsw | 1 000 | 5.385ms | 5.385μs | 3.386μs | 20.898μs | ░░░░░░░░░░ 0.1% |
| lh | 1 000 | 4.714ms | 4.714μs | 3.056μs | 65.530μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 4.459ms | 4.459μs | 2.865μs | 26.319μs | ░░░░░░░░░░ 0.0% |
| lb | 1 000 | 4.275ms | 4.275μs | 2.885μs | 15.538μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 4.151ms | 4.151μs | 2.765μs | 16.580μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.4% · 44.771ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 42.441ms | 42.441ms | 42.441ms | 42.441ms | ░░░░░░░░░░ 0.4% |
| build_frame | 1 | 1.312ms | 1.312ms | 1.312ms | 1.312ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.018ms | 1.018ms | 1.018ms | 1.018ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.1% · 11.890ms · 16 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_half | 1 | 88.542μs | 88.542μs | 88.542μs | 88.542μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 11.801ms · 16 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fast_read_word_aligned | 6 000 | 2.741ms | 0.457μs | 0.310μs | 15.508μs | ░░░░░░░░░░ 0.0% |
| fast_read_word_float | 4 000 | 2.589ms | 0.647μs | 0.370μs | 5.390μs | ░░░░░░░░░░ 0.0% |
| fast_write_word_aligned | 1 999 | 2.469ms | 1.235μs | 0.871μs | 9.798μs | ░░░░░░░░░░ 0.0% |
| fast_write_word | 1 000 | 1.489ms | 1.489μs | 0.991μs | 6.632μs | ░░░░░░░░░░ 0.0% |
| fast_write_word_float | 1 000 | 1.468ms | 1.468μs | 0.992μs | 8.325μs | ░░░░░░░░░░ 0.0% |
| fast_read_word | 2 000 | 1.022ms | 0.511μs | 0.360μs | 2.976μs | ░░░░░░░░░░ 0.0% |
| compute_addr | 1 | 14.667μs | 14.667μs | 14.667μs | 14.667μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 | 3.206μs | 3.206μs | 3.206μs | 3.206μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 1 | 2.986μs | 2.986μs | 2.986μs | 2.986μs | ░░░░░░░░░░ 0.0% |
| read_word | 1 | 2.124μs | 2.124μs | 2.124μs | 2.124μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 1 | 0.842μs | 0.842μs | 0.842μs | 0.842μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.1% · 10.544ms · 36 002 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 36 002 | 10.544ms | 0.293μs | 0.210μs | 36.366μs | ░░░░░░░░░░ 0.1% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 1811.405ms | 1811.405ms | 1811.405ms | 1811.405ms |
| computer:cycle/run_until_end | 1 | 1767.772ms | 1767.772ms | 1767.772ms | 1767.772ms |
| computer:reset | 1 | 43.506ms | 43.506ms | 43.506ms | 43.506ms |
| computer:screen/init_screen | 1 | 42.441ms | 42.441ms | 42.441ms | 42.441ms |
| computer:screen/build_frame | 1 | 1.312ms | 1.312ms | 1.312ms | 1.312ms |
| computer:screen/build_floor | 1 | 1.018ms | 1.018ms | 1.018ms | 1.018ms |
| computer:tick | 120 | 45.677ms | 380.641μs | 223.731μs | 668.156μs |
| computer:instruction/divu | 1000 | 298.491ms | 298.491μs | 249.217μs | 568.223μs |
| computer:instruction/remu | 1000 | 297.021ms | 297.021μs | 245.691μs | 572.620μs |
| computer:alu/int/divu | 1000 | 288.899ms | 288.899μs | 241.693μs | 554.147μs |
| computer:alu/int/remu | 1000 | 287.255ms | 287.255μs | 238.408μs | 547.014μs |
| computer:alu/int/div_rem_unsigned | 2000 | 571.404ms | 285.702μs | 236.023μs | 552.904μs |
| computer:instruction/fclass.s | 1000 | 209.918ms | 209.918μs | 169.932μs | 506.590μs |
| computer:cycle/do_block | 11002 | 1752.821ms | 159.318μs | 5.941μs | 35.230ms |
| computer:cycle/run_block | 11002 | 1603.984ms | 145.790μs | 0.530μs | 35.224ms |
| computer:instruction/sh | 1 | 105.023μs | 105.023μs | 105.023μs | 105.023μs |
| computer:look_hit | 120 | 11.490ms | 95.753μs | 41.886μs | 215.325μs |
| computer:memory/write_half | 1 | 88.542μs | 88.542μs | 88.542μs | 88.542μs |
| computer:instruction/fcvt.wu.s | 1000 | 68.417ms | 68.417μs | 54.119μs | 211.538μs |
| computer:cycle/input/write_keys_to_memory | 120 | 8.005ms | 66.706μs | 30.847μs | 123.547μs |
| computer:instruction/fcvt.w.s | 1000 | 59.370ms | 59.370μs | 44.531μs | 245.471μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 58.438ms | 58.438μs | 46.936μs | 152.980μs |
| computer:cycle/stdout/init_ascii | 1 | 54.179μs | 54.179μs | 54.179μs | 54.179μs |
| computer:alu/int/shr_u | 2000 | 90.682ms | 45.341μs | 31.487μs | 149.074μs |
| computer:cycle/time/setup | 1 | 36.878μs | 36.878μs | 36.878μs | 36.878μs |
| computer:instruction/jalr | 1001 | 36.756ms | 36.719μs | 22.151μs | 119.800μs |
| computer:instruction/rem | 1000 | 34.933ms | 34.933μs | 25.326μs | 134.697μs |
| computer:alu/float/float_round_to_int | 2000 | 66.313ms | 33.156μs | 24.284μs | 167.327μs |
| computer:alu/int/mask_low_bits | 5000 | 149.627ms | 29.925μs | 23.152μs | 122.254μs |
| computer:alu/int/clear_bit0 | 1001 | 23.654ms | 23.630μs | 17.453μs | 79.956μs |
| computer:alu/int/rem | 1000 | 22.690ms | 22.690μs | 17.713μs | 61.613μs |
| computer:instruction/xori | 1000 | 21.936ms | 21.936μs | 14.887μs | 93.001μs |
| computer:instruction/fmv.x.w | 1000 | 21.705ms | 21.705μs | 15.779μs | 115.893μs |
| computer:alu/int/mod_pow2 | 5000 | 102.242ms | 20.448μs | 15.689μs | 82.521μs |
| computer:instruction/ori | 1000 | 19.691ms | 19.691μs | 14.036μs | 82.982μs |
| computer:instruction/andi | 1000 | 19.504ms | 19.504μs | 14.066μs | 102.288μs |
| computer:instruction/bltu | 1000 | 16.358ms | 16.358μs | 10.830μs | 76.019μs |
| computer:cycle/do_cycle | 7001 | 108.791ms | 15.539μs | 3.506μs | 159.412μs |
| computer:instruction/fcvt.s.wu | 1000 | 14.970ms | 14.970μs | 11.430μs | 63.677μs |
| computer:memory/__internal/compute_addr | 1 | 14.667μs | 14.667μs | 14.667μs | 14.667μs |
| computer:instruction/div | 1000 | 14.039ms | 14.039μs | 10.639μs | 39.532μs |
| computer:instruction/fsgnj.s | 1000 | 13.842ms | 13.842μs | 8.586μs | 321.881μs |
| computer:instruction/bgeu | 1000 | 13.174ms | 13.174μs | 9.527μs | 44.802μs |
| computer:instruction/fast/sh | 1000 | 12.872ms | 12.872μs | 8.084μs | 141.569μs |
| computer:instruction/sltu | 1000 | 12.664ms | 12.664μs | 9.307μs | 47.377μs |
| computer:alu/int/xor | 1000 | 12.612ms | 12.612μs | 7.744μs | 71.852μs |
| computer:instruction/sltiu | 1000 | 12.611ms | 12.611μs | 9.378μs | 47.247μs |
| computer:cycle/run_predecoded | 7001 | 86.593ms | 12.369μs | 1.282μs | 135.609μs |
| computer:instruction/fmv.w.x | 1000 | 11.950ms | 11.950μs | 8.565μs | 81.099μs |
| computer:instruction/fcvt.s.w | 1000 | 11.308ms | 11.308μs | 8.495μs | 59.820μs |
| computer:alu/float/float_to_raw_int_bits | 2000 | 22.117ms | 11.058μs | 7.815μs | 74.547μs |
| computer:instruction/slti | 1000 | 10.971ms | 10.971μs | 7.514μs | 139.255μs |
| computer:instruction/fast/sb | 1000 | 10.811ms | 10.811μs | 7.363μs | 314.046μs |
| computer:instruction/mulhu | 1000 | 10.771ms | 10.771μs | 8.275μs | 33.080μs |
| computer:alu/int/or | 1000 | 10.411ms | 10.411μs | 6.953μs | 59.198μs |
| computer:instruction/srl | 1000 | 10.295ms | 10.295μs | 7.564μs | 37.679μs |
| computer:instruction/mulhsu | 1000 | 10.290ms | 10.290μs | 7.955μs | 59.839μs |
| computer:instruction/sll | 1000 | 10.265ms | 10.265μs | 7.534μs | 43.590μs |
| computer:alu/int/bitwise_op | 3000 | 30.322ms | 10.107μs | 6.252μs | 71.701μs |
| computer:instruction/flt.s | 1000 | 10.090ms | 10.090μs | 7.704μs | 50.081μs |
| computer:instruction/fmax.s | 1000 | 9.993ms | 9.993μs | 7.564μs | 45.543μs |
| computer:instruction/fmin.s | 1000 | 9.922ms | 9.922μs | 7.424μs | 46.655μs |
| computer:instruction/mulh | 1000 | 9.899ms | 9.899μs | 7.404μs | 73.345μs |
| computer:alu/int/and | 1000 | 9.810ms | 9.810μs | 6.813μs | 73.895μs |
| computer:instruction/fle.s | 1000 | 9.774ms | 9.774μs | 7.304μs | 39.853μs |
| computer:instruction/slt | 1000 | 9.718ms | 9.718μs | 7.003μs | 51.104μs |
| computer:instruction/fsgnjn.s | 1000 | 9.703ms | 9.703μs | 6.993μs | 64.559μs |
| computer:instruction/fsgnjx.s | 1000 | 9.606ms | 9.606μs | 7.303μs | 79.105μs |
| computer:instruction/feq.s | 1000 | 9.385ms | 9.385μs | 7.203μs | 42.648μs |
| computer:instruction/mul | 1000 | 9.313ms | 9.313μs | 6.812μs | 46.746μs |
| computer:instruction/sra | 1000 | 8.665ms | 8.665μs | 6.702μs | 37.028μs |
| computer:instruction/fast/sw | 1000 | 6.782ms | 6.782μs | 4.227μs | 45.674μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 6.103ms | 6.103μs | 4.698μs | 21.509μs |
| computer:alu/float/float_to_raw_int_bits_normal | 2000 | 11.372ms | 5.686μs | 4.047μs | 41.927μs |
| computer:alu/int/hw_sub | 6000 | 32.817ms | 5.470μs | 3.847μs | 24.485μs |
| computer:instruction/fast/fsw | 1000 | 5.385ms | 5.385μs | 3.386μs | 20.898μs |
| computer:alu/int/div | 1000 | 5.299ms | 5.299μs | 3.767μs | 19.005μs |
| computer:instruction/fast/lh | 1000 | 4.714ms | 4.714μs | 3.056μs | 65.530μs |
| computer:instruction/fast/lw | 2000 | 8.989ms | 4.495μs | 2.765μs | 29.314μs |
| computer:instruction/fast/lhu | 1000 | 4.459ms | 4.459μs | 2.865μs | 26.319μs |
| computer:instruction/fast/lb | 1000 | 4.275ms | 4.275μs | 2.885μs | 15.538μs |
| computer:instruction/fast/lbu | 1000 | 4.151ms | 4.151μs | 2.765μs | 16.580μs |
| computer:alu/int/low31 | 7001 | 28.474ms | 4.067μs | 3.036μs | 23.714μs |
| computer:alu/int/hw_mul | 7001 | 28.425ms | 4.060μs | 2.404μs | 20.438μs |
| computer:alu/float/float_sub | 4000 | 16.118ms | 4.030μs | 2.765μs | 24.865μs |
| computer:alu/float/float_add | 2000 | 7.620ms | 3.810μs | 2.805μs | 23.914μs |
| computer:alu/float/float_to_raw_int_bits_highbit | 2000 | 7.441ms | 3.721μs | 2.795μs | 25.537μs |
| computer:alu/float/int_bits_to_float | 1000 | 3.262ms | 3.262μs | 1.924μs | 13.625μs |
| computer:memory/__internal/write_word | 1 | 3.206μs | 3.206μs | 3.206μs | 3.206μs |
| computer:alu/int/hw_div | 9001 | 28.822ms | 3.202μs | 2.464μs | 24.415μs |
| computer:alu/float/float_to_int_trunc | 5000 | 14.948ms | 2.990μs | 2.294μs | 58.778μs |
| computer:memory/__internal/check_code_write | 1 | 2.986μs | 2.986μs | 2.986μs | 2.986μs |
| computer:alu/float/float_floor | 4000 | 11.862ms | 2.966μs | 2.285μs | 18.624μs |
| computer:alu/float/int_to_float | 4000 | 10.565ms | 2.641μs | 1.863μs | 25.957μs |
| computer:alu/int/compare_unsigned | 4000 | 8.859ms | 2.215μs | 1.523μs | 15.438μs |
| computer:memory/__internal/read_word | 1 | 2.124μs | 2.124μs | 2.124μs | 2.124μs |
| computer:alu/int/add | 1001 | 1.912ms | 1.911μs | 1.072μs | 10.329μs |
| computer:memory/__internal/fast_write_word | 1000 | 1.489ms | 1.489μs | 0.991μs | 6.632μs |
| computer:memory/__internal/fast_write_word_float | 1000 | 1.468ms | 1.468μs | 0.992μs | 8.325μs |
| computer:memory/__internal/fast_write_word_aligned | 1999 | 2.469ms | 1.235μs | 0.871μs | 9.798μs |
| computer:memory/__internal/maybe_materialize | 1 | 0.842μs | 0.842μs | 0.842μs | 0.842μs |
| computer:alu/int/pow2 | 6000 | 4.077ms | 0.680μs | 0.511μs | 4.608μs |
| computer:memory/__internal/fast_read_word_float | 4000 | 2.589ms | 0.647μs | 0.370μs | 5.390μs |
| computer:memory/__internal/fast_read_word | 2000 | 1.022ms | 0.511μs | 0.360μs | 2.976μs |
| computer:memory/__internal/fast_read_word_aligned | 6000 | 2.741ms | 0.457μs | 0.310μs | 15.508μs |
| computer:alu/stack/pop | 72004 | 23.931ms | 0.332μs | 0.230μs | 19.025μs |
| computer:alu/stack/push | 72004 | 23.653ms | 0.329μs | 0.250μs | 18.554μs |
| computer:debug/print_log | 36002 | 10.544ms | 0.293μs | 0.210μs | 36.366μs |
