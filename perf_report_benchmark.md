# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 224132.665ms · 13 781 304 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| reset | 1 | 39.104ms | 39.104ms | 39.104ms | 39.104ms | ░░░░░░░░░░ 0.0% |
| tick | 261 | 11.801ms | 45.213μs | 32.892μs | 108.071μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▍░░░░░ 43.7% · 97871.949ms · 13 357 016 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — ██▊░░░░░░░ 27.9% · 62444.310ms · 4 697 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 125 000 | 12463.887ms | 99.711μs | 28.313μs | 76.684ms | ▌░░░░░░░░░ 5.6% |
| mod_pow2 | 455 000 | 8296.040ms | 18.233μs | 15.238μs | 12.406ms | ▍░░░░░░░░░ 3.7% |
| mul_unsigned_64 | 4 000 | 7700.518ms | 1.925ms | 1.703ms | 74.115ms | ▍░░░░░░░░░ 3.4% |
| mask_low_bits | 209 000 | 5724.290ms | 27.389μs | 22.391μs | 76.530ms | ▎░░░░░░░░░ 2.6% |
| hw_sub | 860 000 | 4393.837ms | 5.109μs | 3.757μs | 71.840ms | ▎░░░░░░░░░ 2.0% |
| hw_mul | 708 001 | 2274.474ms | 3.213μs | 2.144μs | 2.475ms | ▏░░░░░░░░░ 1.0% |
| mul_unsigned_64_step | 64 000 | 2262.277ms | 35.348μs | 26.539μs | 70.230ms | ▏░░░░░░░░░ 1.0% |
| mulhsu | 1 000 | 1992.280ms | 1.992ms | 1.733ms | 74.133ms | ▏░░░░░░░░░ 0.9% |
| mulhu | 1 000 | 1951.551ms | 1.952ms | 1.709ms | 72.350ms | ▏░░░░░░░░░ 0.9% |
| hw_div | 677 001 | 1939.457ms | 2.865μs | 2.364μs | 103.562μs | ▏░░░░░░░░░ 0.9% |
| mulh | 1 000 | 1909.383ms | 1.909ms | 1.729ms | 3.763ms | ▏░░░░░░░░░ 0.9% |
| mul | 1 000 | 1901.207ms | 1.901ms | 1.736ms | 3.372ms | ▏░░░░░░░░░ 0.8% |
| shr_u | 34 000 | 1690.754ms | 49.728μs | 27.752μs | 219.308μs | ▏░░░░░░░░░ 0.8% |
| bitwise_op | 103 000 | 1381.673ms | 13.414μs | 8.185μs | 148.466μs | ░░░░░░░░░░ 0.6% |
| or | 99 000 | 1333.577ms | 13.470μs | 8.917μs | 137.125μs | ░░░░░░░░░░ 0.6% |
| low31 | 366 001 | 1310.876ms | 3.582μs | 2.945μs | 2.466ms | ░░░░░░░░░░ 0.6% |
| hw_add | 169 000 | 1040.796ms | 6.159μs | 3.807μs | 70.031ms | ░░░░░░░░░░ 0.5% |
| div_rem_unsigned | 2 000 | 587.615ms | 293.807μs | 242.711μs | 604.884μs | ░░░░░░░░░░ 0.3% |
| pow2 | 733 000 | 456.809ms | 0.623μs | 0.470μs | 83.785μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 316.844ms | 316.844μs | 284.429μs | 613.090μs | ░░░░░░░░░░ 0.1% |
| remu | 1 000 | 282.645ms | 282.645μs | 249.183μs | 545.404μs | ░░░░░░░░░░ 0.1% |
| compare_unsigned | 4 000 | 232.666ms | 58.166μs | 37.951μs | 10.909ms | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 000 | 215.911ms | 23.990μs | 15.419μs | 10.785ms | ░░░░░░░░░░ 0.1% |
| shr_s | 2 000 | 116.496ms | 58.248μs | 46.476μs | 125.945μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 99.074ms | 49.537μs | 35.096μs | 151.261μs | ░░░░░░░░░░ 0.0% |
| sub | 3 000 | 88.672ms | 29.557μs | 18.474μs | 101.289μs | ░░░░░░░░░░ 0.0% |
| add | 47 004 | 84.110ms | 1.789μs | 0.761μs | 67.596μs | ░░░░░░░░░░ 0.0% |
| negate | 3 000 | 57.953ms | 19.318μs | 12.513μs | 87.913μs | ░░░░░░░░░░ 0.0% |
| copy_negated_sign_bit | 1 000 | 55.240ms | 55.240μs | 45.986μs | 120.484μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 54.631ms | 27.315μs | 19.957μs | 101.458μs | ░░░░░░░░░░ 0.0% |
| sign_extend_16 | 1 000 | 40.770ms | 40.770μs | 35.416μs | 92.713μs | ░░░░░░░░░░ 0.0% |
| sign_extend_8 | 1 000 | 38.876ms | 38.876μs | 34.063μs | 113.992μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 34.733ms | 34.733μs | 26.770μs | 126.185μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 33.828ms | 33.794μs | 19.055μs | 96.389μs | ░░░░░░░░░░ 0.0% |
| not | 3 000 | 33.167ms | 11.056μs | 8.285μs | 71.584μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 21.165ms | 21.165μs | 17.252μs | 53.920μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 18.625ms | 18.625μs | 15.299μs | 55.703μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 7.603ms | 7.603μs | 5.390μs | 68.447μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — █▌░░░░░░░░ 14.7% · 33000.191ms · 400 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 16329.506ms | 2.041ms | 1.771ms | 78.719ms | ▊░░░░░░░░░ 7.3% |
| extract_mantissa_bits | 8 000 | 14250.906ms | 1.781ms | 1.542ms | 78.378ms | ▋░░░░░░░░░ 6.4% |
| float_mul | 197 000 | 709.420ms | 3.601μs | 2.635μs | 12.656ms | ░░░░░░░░░░ 0.3% |
| int_bits_to_float | 4 000 | 626.956ms | 156.739μs | 129.451μs | 346.494μs | ░░░░░░░░░░ 0.3% |
| float_sub | 120 000 | 486.419ms | 4.053μs | 2.685μs | 101.989μs | ░░░░░░░░░░ 0.2% |
| float_round_to_int | 2 000 | 128.467ms | 64.233μs | 26.990μs | 190.224μs | ░░░░░░░░░░ 0.1% |
| float_div | 18 000 | 110.043ms | 6.114μs | 2.665μs | 51.125μs | ░░░░░░░░░░ 0.0% |
| float_to_unsigned_int | 1 000 | 89.113ms | 89.113μs | 70.912μs | 184.734μs | ░░░░░░░░░░ 0.0% |
| float_add | 9 000 | 69.163ms | 7.685μs | 2.815μs | 59.771μs | ░░░░░░░░░░ 0.0% |
| bits_to_fraction | 4 000 | 62.890ms | 15.722μs | 9.618μs | 74.408μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 4 000 | 29.278ms | 7.319μs | 2.935μs | 83.695μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 21.354ms | 4.271μs | 2.314μs | 42.069μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 19.921ms | 6.640μs | 2.394μs | 40.365μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 19.773ms | 2.472μs | 1.363μs | 45.685μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 17.518ms | 4.379μs | 1.834μs | 36.768μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 17.382ms | 4.345μs | 2.284μs | 39.674μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 12.084ms | 12.084μs | 8.235μs | 43.191μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 2427.447ms · 8 260 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 4 130 004 | 1260.783ms | 0.305μs | 0.220μs | 9.059ms | ░░░░░░░░░░ 0.6% |
| push | 4 130 004 | 1166.664ms | 0.282μs | 0.220μs | 72.895μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▉░░░░░░░ 28.1% · 63052.908ms · 228 016 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 31868.616ms | 419.296μs | 10.360μs | 80.851ms | █▍░░░░░░░░ 14.2% |
| run_predecoded | 76 005 | 30580.802ms | 402.353μs | 2.675μs | 80.779ms | █▍░░░░░░░░ 13.6% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.3% · 603.396ms · 76 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 76 005 | 603.396ms | 7.939μs | 3.887μs | 2.492ms | ░░░░░░░░░░ 0.3% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 94.085μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 94.085μs | 94.085μs | 94.085μs | 94.085μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▍░░░░░░░░ 14.3% · 32095.006ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 32095.006ms | 32095.006ms | 32095.006ms | 32095.006ms | █▍░░░░░░░░ 14.3% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.3% · 29792.554ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 4361.259ms | 4.361ms | 3.993ms | 16.030ms | ▎░░░░░░░░░ 1.9% |
| fsgnjn.s | 1 000 | 4326.920ms | 4.327ms | 3.919ms | 80.753ms | ▎░░░░░░░░░ 1.9% |
| fsgnjx.s | 1 000 | 4198.052ms | 4.198ms | 3.850ms | 8.191ms | ▏░░░░░░░░░ 1.9% |
| fclass.s | 1 000 | 2296.281ms | 2.296ms | 2.078ms | 4.507ms | ▏░░░░░░░░░ 1.0% |
| fmv.x.w | 1 000 | 2184.771ms | 2.185ms | 1.850ms | 78.739ms | ▏░░░░░░░░░ 1.0% |
| mulhsu | 1 000 | 2055.341ms | 2.055ms | 1.783ms | 74.187ms | ▏░░░░░░░░░ 0.9% |
| mulhu | 1 000 | 2016.046ms | 2.016ms | 1.765ms | 72.420ms | ▏░░░░░░░░░ 0.9% |
| mulh | 1 000 | 1968.766ms | 1.969ms | 1.773ms | 3.853ms | ▏░░░░░░░░░ 0.9% |
| mul | 1 000 | 1914.697ms | 1.915ms | 1.747ms | 3.399ms | ▏░░░░░░░░░ 0.9% |
| sb | 1 000 | 340.465ms | 340.465μs | 297.013μs | 642.644μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 333.813ms | 333.813μs | 297.643μs | 710.100μs | ░░░░░░░░░░ 0.1% |
| remu | 1 000 | 299.283ms | 299.283μs | 263.379μs | 592.401μs | ░░░░░░░░░░ 0.1% |
| sh | 1 000 | 263.600ms | 263.600μs | 222.834μs | 515.428μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 168.687ms | 168.687μs | 143.417μs | 368.064μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 156.500ms | 156.500μs | 130.983μs | 329.372μs | ░░░░░░░░░░ 0.1% |
| lb | 1 000 | 154.088ms | 154.088μs | 133.879μs | 325.575μs | ░░░░░░░░░░ 0.1% |
| slli | 1 000 | 149.656ms | 149.656μs | 111.658μs | 362.424μs | ░░░░░░░░░░ 0.1% |
| lh | 1 000 | 139.727ms | 139.727μs | 119.362μs | 775.692μs | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 127.432ms | 127.432μs | 106.518μs | 273.648μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 126.820ms | 63.410μs | 23.654μs | 321.828μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 113.658ms | 113.658μs | 94.145μs | 220.800μs | ░░░░░░░░░░ 0.1% |
| fcvt.wu.s | 1 000 | 109.347ms | 109.347μs | 86.481μs | 263.420μs | ░░░░░░░░░░ 0.0% |
| sra | 1 000 | 101.452ms | 101.452μs | 84.658μs | 255.545μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 98.931ms | 98.931μs | 81.732μs | 235.578μs | ░░░░░░░░░░ 0.0% |
| bltu | 1 000 | 98.251ms | 98.251μs | 79.227μs | 258.831μs | ░░░░░░░░░░ 0.0% |
| srli | 1 000 | 90.510ms | 90.510μs | 76.022μs | 265.063μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 88.102ms | 88.102μs | 72.545μs | 304.587μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 77.827ms | 77.827μs | 48.119μs | 261.175μs | ░░░░░░░░░░ 0.0% |
| flw | 4 000 | 77.424ms | 19.356μs | 10.590μs | 113.641μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 76.041ms | 76.041μs | 53.600μs | 10.925ms | ░░░░░░░░░░ 0.0% |
| srai | 1 000 | 75.353ms | 75.353μs | 63.808μs | 178.712μs | ░░░░░░░░░░ 0.0% |
| sltu | 1 000 | 73.943ms | 73.943μs | 59.321μs | 287.465μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 72.326ms | 72.326μs | 42.119μs | 492.666μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 69.317ms | 69.317μs | 40.185μs | 417.476μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 67.101ms | 67.101μs | 52.648μs | 206.213μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 64.334ms | 64.334μs | 51.907μs | 212.315μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 63.463ms | 63.463μs | 45.655μs | 263.270μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 59.564ms | 59.504μs | 25.277μs | 185.946μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 59.366ms | 59.366μs | 45.445μs | 139.760μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 44.899ms | 14.951μs | 3.006μs | 108.532μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 44.493ms | 44.493μs | 25.457μs | 121.927μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 44.380ms | 44.380μs | 36.888μs | 145.000μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 41.908ms | 41.908μs | 33.532μs | 103.222μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 41.375ms | 41.375μs | 32.791μs | 106.368μs | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 40.509ms | 40.509μs | 30.727μs | 144.299μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 38.651ms | 38.651μs | 23.183μs | 110.816μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 33.000ms | 33.000μs | 27.741μs | 98.473μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 29.865ms | 29.865μs | 23.103μs | 87.983μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 27.688ms | 27.688μs | 20.238μs | 134.961μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 25.936ms | 25.936μs | 19.817μs | 90.438μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 25.808ms | 25.808μs | 21.130μs | 59.491μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 25.804ms | 25.804μs | 15.409μs | 109.814μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 25.240ms | 25.240μs | 19.597μs | 97.712μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 23.453ms | 23.453μs | 18.534μs | 87.824μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 23.257ms | 23.257μs | 18.745μs | 73.156μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 22.915ms | 22.915μs | 17.943μs | 85.940μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 22.335ms | 22.335μs | 17.523μs | 96.419μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 17.493ms | 17.493μs | 12.623μs | 69.930μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 17.259ms | 17.259μs | 11.652μs | 86.290μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 16.612ms | 16.612μs | 12.293μs | 84.648μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 14.602ms | 14.602μs | 11.071μs | 76.172μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 13.985ms | 13.985μs | 10.649μs | 57.377μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 12.575ms | 12.575μs | 10.018μs | 48.721μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.5% · 1200.797ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_byte | 1 000 | 316.560ms | 316.560μs | 277.886μs | 597.100μs | ░░░░░░░░░░ 0.1% |
| write_half | 1 000 | 250.228ms | 250.228μs | 210.892μs | 481.125μs | ░░░░░░░░░░ 0.1% |
| read_byte | 2 000 | 185.119ms | 92.559μs | 73.106μs | 200.142μs | ░░░░░░░░░░ 0.1% |
| read_half | 2 000 | 157.094ms | 78.547μs | 62.987μs | 397.008μs | ░░░░░░░░░░ 0.1% |
| read_word_float | 4 000 | 59.730ms | 14.932μs | 9.287μs | 68.628μs | ░░░░░░░░░░ 0.0% |
| read_word | 2 000 | 40.607ms | 20.303μs | 9.959μs | 80.470μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 29.353ms | 29.353μs | 22.733μs | 89.196μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 15.733ms | 15.733μs | 11.712μs | 49.532μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 146.373ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| compute_addr | 12 000 | 75.512ms | 6.293μs | 2.865μs | 71.112μs | ░░░░░░░░░░ 0.0% |
| read_word_float | 4 000 | 18.462ms | 4.615μs | 2.695μs | 47.879μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 18.180ms | 1.515μs | 0.521μs | 36.067μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 14.450ms | 4.817μs | 1.954μs | 43.220μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 11.167ms | 2.792μs | 0.671μs | 14.176μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 4.884ms | 0.611μs | 0.170μs | 10.059μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 3.718ms | 3.718μs | 2.635μs | 9.718μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 37.696ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 37.696ms | 37.696ms | 37.696ms | 37.696ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 30.850ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 69 004 | 30.850ms | 0.447μs | 0.210μs | 53.890μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 32095.006ms | 32095.006ms | 32095.006ms | 32095.006ms |
| computer:reset | 1 | 39.104ms | 39.104ms | 39.104ms | 39.104ms |
| computer:screen/init_screen | 1 | 37.696ms | 37.696ms | 37.696ms | 37.696ms |
| computer:instruction/fsgnj.s | 1000 | 4361.259ms | 4.361ms | 3.993ms | 16.030ms |
| computer:instruction/fsgnjn.s | 1000 | 4326.920ms | 4.327ms | 3.919ms | 80.753ms |
| computer:instruction/fsgnjx.s | 1000 | 4198.052ms | 4.198ms | 3.850ms | 8.191ms |
| computer:instruction/fclass.s | 1000 | 2296.281ms | 2.296ms | 2.078ms | 4.507ms |
| computer:instruction/fmv.x.w | 1000 | 2184.771ms | 2.185ms | 1.850ms | 78.739ms |
| computer:instruction/mulhsu | 1000 | 2055.341ms | 2.055ms | 1.783ms | 74.187ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 16329.506ms | 2.041ms | 1.771ms | 78.719ms |
| computer:instruction/mulhu | 1000 | 2016.046ms | 2.016ms | 1.765ms | 72.420ms |
| computer:alu/int/mulhsu | 1000 | 1992.280ms | 1.992ms | 1.733ms | 74.133ms |
| computer:instruction/mulh | 1000 | 1968.766ms | 1.969ms | 1.773ms | 3.853ms |
| computer:alu/int/mulhu | 1000 | 1951.551ms | 1.952ms | 1.709ms | 72.350ms |
| computer:alu/int/mul_unsigned_64 | 4000 | 7700.518ms | 1.925ms | 1.703ms | 74.115ms |
| computer:instruction/mul | 1000 | 1914.697ms | 1.915ms | 1.747ms | 3.399ms |
| computer:alu/int/mulh | 1000 | 1909.383ms | 1.909ms | 1.729ms | 3.763ms |
| computer:alu/int/mul | 1000 | 1901.207ms | 1.901ms | 1.736ms | 3.372ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 14250.906ms | 1.781ms | 1.542ms | 78.378ms |
| computer:cycle/do_cycle | 76005 | 31868.616ms | 419.296μs | 10.360μs | 80.851ms |
| computer:cycle/run_predecoded | 76005 | 30580.802ms | 402.353μs | 2.675μs | 80.779ms |
| computer:instruction/sb | 1000 | 340.465ms | 340.465μs | 297.013μs | 642.644μs |
| computer:instruction/divu | 1000 | 333.813ms | 333.813μs | 297.643μs | 710.100μs |
| computer:alu/int/divu | 1000 | 316.844ms | 316.844μs | 284.429μs | 613.090μs |
| computer:memory/write_byte | 1000 | 316.560ms | 316.560μs | 277.886μs | 597.100μs |
| computer:instruction/remu | 1000 | 299.283ms | 299.283μs | 263.379μs | 592.401μs |
| computer:alu/int/div_rem_unsigned | 2000 | 587.615ms | 293.807μs | 242.711μs | 604.884μs |
| computer:alu/int/remu | 1000 | 282.645ms | 282.645μs | 249.183μs | 545.404μs |
| computer:instruction/sh | 1000 | 263.600ms | 263.600μs | 222.834μs | 515.428μs |
| computer:memory/write_half | 1000 | 250.228ms | 250.228μs | 210.892μs | 481.125μs |
| computer:instruction/fmv.w.x | 1000 | 168.687ms | 168.687μs | 143.417μs | 368.064μs |
| computer:alu/float/int_bits_to_float | 4000 | 626.956ms | 156.739μs | 129.451μs | 346.494μs |
| computer:instruction/sll | 1000 | 156.500ms | 156.500μs | 130.983μs | 329.372μs |
| computer:instruction/lb | 1000 | 154.088ms | 154.088μs | 133.879μs | 325.575μs |
| computer:instruction/slli | 1000 | 149.656ms | 149.656μs | 111.658μs | 362.424μs |
| computer:instruction/lh | 1000 | 139.727ms | 139.727μs | 119.362μs | 775.692μs |
| computer:instruction/fcvt.w.s | 1000 | 127.432ms | 127.432μs | 106.518μs | 273.648μs |
| computer:instruction/srl | 1000 | 113.658ms | 113.658μs | 94.145μs | 220.800μs |
| computer:instruction/fcvt.wu.s | 1000 | 109.347ms | 109.347μs | 86.481μs | 263.420μs |
| computer:instruction/sra | 1000 | 101.452ms | 101.452μs | 84.658μs | 255.545μs |
| computer:alu/int/shl | 125000 | 12463.887ms | 99.711μs | 28.313μs | 76.684ms |
| computer:instruction/lbu | 1000 | 98.931ms | 98.931μs | 81.732μs | 235.578μs |
| computer:instruction/bltu | 1000 | 98.251ms | 98.251μs | 79.227μs | 258.831μs |
| computer:cycle/stdout/init_ascii | 1 | 94.085μs | 94.085μs | 94.085μs | 94.085μs |
| computer:memory/read_byte | 2000 | 185.119ms | 92.559μs | 73.106μs | 200.142μs |
| computer:instruction/srli | 1000 | 90.510ms | 90.510μs | 76.022μs | 265.063μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 89.113ms | 89.113μs | 70.912μs | 184.734μs |
| computer:instruction/lhu | 1000 | 88.102ms | 88.102μs | 72.545μs | 304.587μs |
| computer:memory/read_half | 2000 | 157.094ms | 78.547μs | 62.987μs | 397.008μs |
| computer:instruction/fmin.s | 1000 | 77.827ms | 77.827μs | 48.119μs | 261.175μs |
| computer:instruction/sltiu | 1000 | 76.041ms | 76.041μs | 53.600μs | 10.925ms |
| computer:instruction/srai | 1000 | 75.353ms | 75.353μs | 63.808μs | 178.712μs |
| computer:instruction/sltu | 1000 | 73.943ms | 73.943μs | 59.321μs | 287.465μs |
| computer:instruction/div | 1000 | 72.326ms | 72.326μs | 42.119μs | 492.666μs |
| computer:instruction/fcvt.s.w | 1000 | 69.317ms | 69.317μs | 40.185μs | 417.476μs |
| computer:instruction/xori | 1000 | 67.101ms | 67.101μs | 52.648μs | 206.213μs |
| computer:instruction/bgeu | 1000 | 64.334ms | 64.334μs | 51.907μs | 212.315μs |
| computer:alu/float/float_round_to_int | 2000 | 128.467ms | 64.233μs | 26.990μs | 190.224μs |
| computer:instruction/rem | 1000 | 63.463ms | 63.463μs | 45.655μs | 263.270μs |
| computer:instruction/lw | 2000 | 126.820ms | 63.410μs | 23.654μs | 321.828μs |
| computer:instruction/jalr | 1001 | 59.564ms | 59.504μs | 25.277μs | 185.946μs |
| computer:instruction/xor | 1000 | 59.366ms | 59.366μs | 45.445μs | 139.760μs |
| computer:alu/int/shr_s | 2000 | 116.496ms | 58.248μs | 46.476μs | 125.945μs |
| computer:alu/int/compare_unsigned | 4000 | 232.666ms | 58.166μs | 37.951μs | 10.909ms |
| computer:alu/int/copy_negated_sign_bit | 1000 | 55.240ms | 55.240μs | 45.986μs | 120.484μs |
| computer:alu/int/shr_u | 34000 | 1690.754ms | 49.728μs | 27.752μs | 219.308μs |
| computer:alu/int/xor | 2000 | 99.074ms | 49.537μs | 35.096μs | 151.261μs |
| computer:tick | 261 | 11.801ms | 45.213μs | 32.892μs | 108.071μs |
| computer:instruction/or | 1000 | 44.493ms | 44.493μs | 25.457μs | 121.927μs |
| computer:instruction/sub | 1000 | 44.380ms | 44.380μs | 36.888μs | 145.000μs |
| computer:instruction/sw | 1000 | 41.908ms | 41.908μs | 33.532μs | 103.222μs |
| computer:instruction/andi | 1000 | 41.375ms | 41.375μs | 32.791μs | 106.368μs |
| computer:alu/int/sign_extend_16 | 1000 | 40.770ms | 40.770μs | 35.416μs | 92.713μs |
| computer:instruction/and | 1000 | 40.509ms | 40.509μs | 30.727μs | 144.299μs |
| computer:alu/int/sign_extend_8 | 1000 | 38.876ms | 38.876μs | 34.063μs | 113.992μs |
| computer:instruction/ori | 1000 | 38.651ms | 38.651μs | 23.183μs | 110.816μs |
| computer:alu/int/mul_unsigned_64_step | 64000 | 2262.277ms | 35.348μs | 26.539μs | 70.230ms |
| computer:alu/int/rem | 1000 | 34.733ms | 34.733μs | 26.770μs | 126.185μs |
| computer:alu/int/clear_bit0 | 1001 | 33.828ms | 33.794μs | 19.055μs | 96.389μs |
| computer:instruction/fnmsub | 1000 | 33.000ms | 33.000μs | 27.741μs | 98.473μs |
| computer:instruction/fsw | 1000 | 29.865ms | 29.865μs | 23.103μs | 87.983μs |
| computer:alu/int/sub | 3000 | 88.672ms | 29.557μs | 18.474μs | 101.289μs |
| computer:memory/write_word | 1000 | 29.353ms | 29.353μs | 22.733μs | 89.196μs |
| computer:instruction/fcvt.s.wu | 1000 | 27.688ms | 27.688μs | 20.238μs | 134.961μs |
| computer:alu/int/mask_low_bits | 209000 | 5724.290ms | 27.389μs | 22.391μs | 76.530ms |
| computer:alu/int/and | 2000 | 54.631ms | 27.315μs | 19.957μs | 101.458μs |
| computer:instruction/fadd.s | 1000 | 25.936ms | 25.936μs | 19.817μs | 90.438μs |
| computer:instruction/fnmadd | 1000 | 25.808ms | 25.808μs | 21.130μs | 59.491μs |
| computer:instruction/feq.s | 1000 | 25.804ms | 25.804μs | 15.409μs | 109.814μs |
| computer:instruction/fmadd | 1000 | 25.240ms | 25.240μs | 19.597μs | 97.712μs |
| computer:alu/int/flip_sign_bit | 9000 | 215.911ms | 23.990μs | 15.419μs | 10.785ms |
| computer:instruction/fsub.s | 1000 | 23.453ms | 23.453μs | 18.534μs | 87.824μs |
| computer:instruction/fdiv.s | 1000 | 23.257ms | 23.257μs | 18.745μs | 73.156μs |
| computer:instruction/fmul.s | 1000 | 22.915ms | 22.915μs | 17.943μs | 85.940μs |
| computer:instruction/fmsub | 1000 | 22.335ms | 22.335μs | 17.523μs | 96.419μs |
| computer:alu/int/xor_sign_bit | 1000 | 21.165ms | 21.165μs | 17.252μs | 53.920μs |
| computer:memory/read_word | 2000 | 40.607ms | 20.303μs | 9.959μs | 80.470μs |
| computer:instruction/flw | 4000 | 77.424ms | 19.356μs | 10.590μs | 113.641μs |
| computer:alu/int/negate | 3000 | 57.953ms | 19.318μs | 12.513μs | 87.913μs |
| computer:alu/int/copy_sign_bit | 1000 | 18.625ms | 18.625μs | 15.299μs | 55.703μs |
| computer:alu/int/mod_pow2 | 455000 | 8296.040ms | 18.233μs | 15.238μs | 12.406ms |
| computer:instruction/slt | 1000 | 17.493ms | 17.493μs | 12.623μs | 69.930μs |
| computer:instruction/fmax.s | 1000 | 17.259ms | 17.259μs | 11.652μs | 86.290μs |
| computer:instruction/add | 1000 | 16.612ms | 16.612μs | 12.293μs | 84.648μs |
| computer:memory/write_word_float | 1000 | 15.733ms | 15.733μs | 11.712μs | 49.532μs |
| computer:alu/float/bits_to_fraction | 4000 | 62.890ms | 15.722μs | 9.618μs | 74.408μs |
| computer:instruction/addi | 3003 | 44.899ms | 14.951μs | 3.006μs | 108.532μs |
| computer:memory/read_word_float | 4000 | 59.730ms | 14.932μs | 9.287μs | 68.628μs |
| computer:instruction/slti | 1000 | 14.602ms | 14.602μs | 11.071μs | 76.172μs |
| computer:instruction/flt.s | 1000 | 13.985ms | 13.985μs | 10.649μs | 57.377μs |
| computer:alu/int/or | 99000 | 1333.577ms | 13.470μs | 8.917μs | 137.125μs |
| computer:alu/int/bitwise_op | 103000 | 1381.673ms | 13.414μs | 8.185μs | 148.466μs |
| computer:instruction/fle.s | 1000 | 12.575ms | 12.575μs | 10.018μs | 48.721μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 12.084ms | 12.084μs | 8.235μs | 43.191μs |
| computer:alu/int/not | 3000 | 33.167ms | 11.056μs | 8.285μs | 71.584μs |
| computer:cycle/input/write_keys_to_memory | 76005 | 603.396ms | 7.939μs | 3.887μs | 2.492ms |
| computer:alu/float/float_add | 9000 | 69.163ms | 7.685μs | 2.815μs | 59.771μs |
| computer:alu/int/div | 1000 | 7.603ms | 7.603μs | 5.390μs | 68.447μs |
| computer:alu/float/int_bits_to_float_apply_sign | 4000 | 29.278ms | 7.319μs | 2.935μs | 83.695μs |
| computer:alu/float/float_neg | 3000 | 19.921ms | 6.640μs | 2.394μs | 40.365μs |
| computer:memory/__internal/compute_addr | 12000 | 75.512ms | 6.293μs | 2.865μs | 71.112μs |
| computer:alu/int/hw_add | 169000 | 1040.796ms | 6.159μs | 3.807μs | 70.031ms |
| computer:alu/float/float_div | 18000 | 110.043ms | 6.114μs | 2.665μs | 51.125μs |
| computer:alu/int/hw_sub | 860000 | 4393.837ms | 5.109μs | 3.757μs | 71.840ms |
| computer:memory/__internal/write_word | 3000 | 14.450ms | 4.817μs | 1.954μs | 43.220μs |
| computer:memory/__internal/read_word_float | 4000 | 18.462ms | 4.615μs | 2.695μs | 47.879μs |
| computer:alu/float/int_to_float | 4000 | 17.518ms | 4.379μs | 1.834μs | 36.768μs |
| computer:alu/float/float_floor | 4000 | 17.382ms | 4.345μs | 2.284μs | 39.674μs |
| computer:alu/float/float_to_int_trunc | 5000 | 21.354ms | 4.271μs | 2.314μs | 42.069μs |
| computer:alu/float/float_sub | 120000 | 486.419ms | 4.053μs | 2.685μs | 101.989μs |
| computer:memory/__internal/write_word_float | 1000 | 3.718ms | 3.718μs | 2.635μs | 9.718μs |
| computer:alu/float/float_mul | 197000 | 709.420ms | 3.601μs | 2.635μs | 12.656ms |
| computer:alu/int/low31 | 366001 | 1310.876ms | 3.582μs | 2.945μs | 2.466ms |
| computer:alu/int/hw_mul | 708001 | 2274.474ms | 3.213μs | 2.144μs | 2.475ms |
| computer:alu/int/hw_div | 677001 | 1939.457ms | 2.865μs | 2.364μs | 103.562μs |
| computer:memory/__internal/check_code_write | 4000 | 11.167ms | 2.792μs | 0.671μs | 14.176μs |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 19.773ms | 2.472μs | 1.363μs | 45.685μs |
| computer:alu/int/add | 47004 | 84.110ms | 1.789μs | 0.761μs | 67.596μs |
| computer:memory/__internal/read_word | 12000 | 18.180ms | 1.515μs | 0.521μs | 36.067μs |
| computer:alu/int/pow2 | 733000 | 456.809ms | 0.623μs | 0.470μs | 83.785μs |
| computer:memory/__internal/maybe_materialize | 8000 | 4.884ms | 0.611μs | 0.170μs | 10.059μs |
| computer:debug/print_log | 69004 | 30.850ms | 0.447μs | 0.210μs | 53.890μs |
| computer:alu/stack/pop | 4130004 | 1260.783ms | 0.305μs | 0.220μs | 9.059ms |
| computer:alu/stack/push | 4130004 | 1166.664ms | 0.282μs | 0.220μs | 72.895μs |
