# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 146957.679ms · 8 923 124 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| tick | 2 028 | 169.587ms | 83.623μs | 32.560μs | 481.347μs | ░░░░░░░░░░ 0.1% |
| reset | 1 | 39.106ms | 39.106ms | 39.106ms | 39.106ms | ░░░░░░░░░░ 0.0% |
| look_hit | 50 | 5.388ms | 107.755μs | 67.196μs | 195.445μs | ░░░░░░░░░░ 0.0% |
| welcome | 1 | 16.461μs | 16.461μs | 16.461μs | 16.461μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▍░░░░░ 43.2% · 63444.914ms · 8 503 016 calls</summary>
<blockquote>
<details open>
<summary><b>float</b> — ██▎░░░░░░░ 22.0% · 32340.070ms · 400 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 15961.805ms | 1.995ms | 1.715ms | 22.977ms | █▏░░░░░░░░ 10.9% |
| extract_mantissa_bits | 8 000 | 14081.156ms | 1.760ms | 1.543ms | 22.705ms | █░░░░░░░░░ 9.6% |
| float_mul | 197 000 | 710.051ms | 3.604μs | 2.685μs | 117.278μs | ░░░░░░░░░░ 0.5% |
| int_bits_to_float | 4 000 | 554.498ms | 138.625μs | 102.942μs | 6.701ms | ░░░░░░░░░░ 0.4% |
| float_sub | 120 000 | 488.309ms | 4.069μs | 2.775μs | 51.967μs | ░░░░░░░░░░ 0.3% |
| float_round_to_int | 2 000 | 117.399ms | 58.700μs | 27.361μs | 179.956μs | ░░░░░░░░░░ 0.1% |
| float_div | 18 000 | 92.947ms | 5.164μs | 2.695μs | 55.413μs | ░░░░░░░░░░ 0.1% |
| float_to_unsigned_int | 1 000 | 79.671ms | 79.671μs | 65.923μs | 145.611μs | ░░░░░░░░░░ 0.1% |
| float_add | 9 000 | 68.952ms | 7.661μs | 2.935μs | 6.426ms | ░░░░░░░░░░ 0.0% |
| bits_to_fraction | 4 000 | 52.668ms | 13.167μs | 7.855μs | 56.595μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 4 000 | 25.505ms | 6.376μs | 2.064μs | 51.877μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 22.237ms | 7.412μs | 2.615μs | 45.494μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 20.716ms | 4.143μs | 2.394μs | 18.163μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 18.972ms | 2.371μs | 0.741μs | 39.152μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 17.753ms | 4.438μs | 2.315μs | 38.211μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 16.492ms | 4.123μs | 1.944μs | 21.530μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 10.939ms | 10.939μs | 8.787μs | 54.121μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>int</b> — ██░░░░░░░░ 20.1% · 29488.983ms · 2 851 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 97 000 | 9666.596ms | 99.656μs | 28.734μs | 20.847ms | ▋░░░░░░░░░ 6.6% |
| mod_pow2 | 294 000 | 5474.977ms | 18.622μs | 15.619μs | 20.640ms | ▍░░░░░░░░░ 3.7% |
| hw_sub | 606 000 | 3135.064ms | 5.173μs | 3.858μs | 19.339ms | ▎░░░░░░░░░ 2.1% |
| mask_low_bits | 102 000 | 2825.663ms | 27.703μs | 23.254μs | 20.649ms | ▎░░░░░░░░░ 1.9% |
| hw_mul | 392 001 | 1372.076ms | 3.500μs | 2.394μs | 20.554ms | ▏░░░░░░░░░ 0.9% |
| bitwise_op | 103 000 | 1235.291ms | 11.993μs | 8.155μs | 16.615ms | ▏░░░░░░░░░ 0.8% |
| or | 99 000 | 1211.754ms | 12.240μs | 8.947μs | 16.616ms | ▏░░░░░░░░░ 0.8% |
| hw_div | 394 001 | 1160.687ms | 2.946μs | 2.424μs | 20.318ms | ▏░░░░░░░░░ 0.8% |
| low31 | 203 001 | 758.759ms | 3.738μs | 3.035μs | 16.984ms | ░░░░░░░░░░ 0.5% |
| div_rem_unsigned | 2 000 | 605.287ms | 302.644μs | 251.658μs | 3.807ms | ░░░░░░░░░░ 0.4% |
| divu | 1 000 | 330.397ms | 330.397μs | 292.836μs | 3.812ms | ░░░░░░░░░░ 0.2% |
| pow2 | 487 000 | 319.370ms | 0.656μs | 0.521μs | 41.889μs | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 286.848ms | 286.848μs | 258.151μs | 541.779μs | ░░░░░░░░░░ 0.2% |
| compare_unsigned | 4 000 | 210.138ms | 52.534μs | 38.351μs | 173.833μs | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 000 | 201.978ms | 22.442μs | 15.859μs | 85.108μs | ░░░░░░░░░░ 0.1% |
| hw_add | 25 000 | 192.633ms | 7.705μs | 4.288μs | 53.589μs | ░░░░░░░░░░ 0.1% |
| shr_u | 2 000 | 102.007ms | 51.004μs | 36.137μs | 122.128μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 85.175ms | 42.588μs | 24.446μs | 138.788μs | ░░░░░░░░░░ 0.1% |
| copy_negated_sign_bit | 1 000 | 52.957ms | 52.957μs | 44.212μs | 114.574μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 44.525ms | 22.262μs | 9.998μs | 74.329μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 37.796ms | 37.796μs | 29.785μs | 81.873μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 35.775ms | 35.775μs | 29.545μs | 73.858μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 33.341ms | 33.308μs | 18.354μs | 68.377μs | ░░░░░░░░░░ 0.0% |
| add | 17 004 | 25.175ms | 1.481μs | 0.791μs | 43.150μs | ░░░░░░░░░░ 0.0% |
| negate | 1 000 | 23.925ms | 23.925μs | 19.767μs | 48.290μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 19.361ms | 19.361μs | 16.120μs | 51.005μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 18.069ms | 18.069μs | 15.018μs | 56.345μs | ░░░░░░░░░░ 0.0% |
| not | 1 000 | 14.025ms | 14.025μs | 11.221μs | 30.767μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 9.334ms | 9.334μs | 6.732μs | 42.790μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 1615.861ms · 5 252 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 2 626 004 | 824.609ms | 0.314μs | 0.250μs | 44.152μs | ░░░░░░░░░░ 0.6% |
| push | 2 626 004 | 791.252ms | 0.301μs | 0.240μs | 92.372μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▉░░░░░░░ 28.5% · 41931.392ms · 228 016 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 21213.965ms | 279.113μs | 11.361μs | 25.599ms | █▌░░░░░░░░ 14.4% |
| run_predecoded | 76 005 | 20270.383ms | 266.698μs | 3.176μs | 25.547ms | █▍░░░░░░░░ 13.8% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.3% · 446.984ms · 76 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 76 005 | 446.984ms | 5.881μs | 3.947μs | 112.800μs | ░░░░░░░░░░ 0.3% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 60.012μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 60.012μs | 60.012μs | 60.012μs | 60.012μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▌░░░░░░░░ 14.6% · 21412.983ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 21412.983ms | 21412.983ms | 21412.983ms | 21412.983ms | █▌░░░░░░░░ 14.6% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.3% · 19541.559ms · 66 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 4388.675ms | 4.389ms | 3.945ms | 21.330ms | ▎░░░░░░░░░ 3.0% |
| fsgnjn.s | 1 000 | 4144.163ms | 4.144ms | 3.722ms | 24.484ms | ▎░░░░░░░░░ 2.8% |
| fsgnjx.s | 1 000 | 4086.428ms | 4.086ms | 3.677ms | 25.532ms | ▎░░░░░░░░░ 2.8% |
| fclass.s | 1 000 | 2237.850ms | 2.238ms | 2.059ms | 5.661ms | ▏░░░░░░░░░ 1.5% |
| fmv.x.w | 1 000 | 2017.490ms | 2.017ms | 1.803ms | 20.700ms | ▏░░░░░░░░░ 1.4% |
| divu | 1 000 | 343.484ms | 343.484μs | 303.906μs | 3.824ms | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 300.245ms | 300.245μs | 270.444μs | 562.228μs | ░░░░░░░░░░ 0.2% |
| fmv.w.x | 1 000 | 149.542ms | 149.542μs | 113.181μs | 6.716ms | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 122.291ms | 122.291μs | 100.928μs | 280.092μs | ░░░░░░░░░░ 0.1% |
| fcvt.wu.s | 1 000 | 96.783ms | 96.783μs | 78.786μs | 193.280μs | ░░░░░░░░░░ 0.1% |
| bltu | 1 000 | 89.775ms | 89.775μs | 75.010μs | 211.584μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 88.143ms | 44.072μs | 18.113μs | 254.544μs | ░░░░░░░░░░ 0.1% |
| flw | 4 000 | 78.950ms | 19.738μs | 11.642μs | 77.625μs | ░░░░░░░░░░ 0.1% |
| sltu | 1 000 | 64.880ms | 64.880μs | 53.981μs | 132.977μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 63.547ms | 63.547μs | 51.025μs | 165.799μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 62.728ms | 62.728μs | 53.099μs | 194.362μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 60.472ms | 60.472μs | 39.063μs | 276.996μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 60.051ms | 60.051μs | 51.225μs | 152.555μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 56.147ms | 56.147μs | 43.641μs | 135.883μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 55.739ms | 55.684μs | 24.035μs | 127.748μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 48.282ms | 48.282μs | 40.395μs | 111.858μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 47.867ms | 47.867μs | 29.275μs | 199.081μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 47.012ms | 47.012μs | 35.085μs | 142.746μs | ░░░░░░░░░░ 0.0% |
| sh | 1 000 | 44.901ms | 44.901μs | 36.739μs | 123.099μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 38.915ms | 38.915μs | 32.841μs | 99.595μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 35.757ms | 11.907μs | 3.316μs | 157.162μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 35.685ms | 35.685μs | 28.764μs | 107.160μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 35.630ms | 35.630μs | 30.066μs | 100.327μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 31.832ms | 31.832μs | 22.132μs | 85.709μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 31.210ms | 31.210μs | 22.803μs | 1.660ms | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 30.859ms | 30.859μs | 21.090μs | 71.803μs | ░░░░░░░░░░ 0.0% |
| sb | 1 000 | 30.129ms | 30.129μs | 24.837μs | 300.350μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 28.448ms | 28.448μs | 21.850μs | 70.552μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 25.923ms | 25.923μs | 20.187μs | 87.393μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 25.235ms | 25.235μs | 20.058μs | 67.136μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 24.840ms | 24.840μs | 18.575μs | 58.338μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 24.049ms | 24.049μs | 19.597μs | 91.781μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 23.318ms | 23.318μs | 18.765μs | 64.370μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 23.046ms | 23.046μs | 14.137μs | 245.858μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 22.873ms | 22.873μs | 17.563μs | 74.298μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 22.779ms | 22.779μs | 18.344μs | 53.309μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 22.073ms | 22.073μs | 17.142μs | 67.015μs | ░░░░░░░░░░ 0.0% |
| lh | 1 000 | 21.480ms | 21.480μs | 17.953μs | 58.339μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 21.378ms | 21.378μs | 16.992μs | 63.088μs | ░░░░░░░░░░ 0.0% |
| lb | 1 000 | 21.242ms | 21.242μs | 17.804μs | 60.042μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 16.641ms | 16.641μs | 13.225μs | 49.212μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 16.624ms | 16.624μs | 13.646μs | 62.256μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 15.435ms | 15.435μs | 10.470μs | 74.209μs | ░░░░░░░░░░ 0.0% |
| srl | 1 000 | 15.047ms | 15.047μs | 12.333μs | 46.988μs | ░░░░░░░░░░ 0.0% |
| sll | 1 000 | 14.630ms | 14.630μs | 11.913μs | 51.967μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 14.161ms | 14.161μs | 11.551μs | 60.312μs | ░░░░░░░░░░ 0.0% |
| mulhu | 1 000 | 14.138ms | 14.138μs | 11.241μs | 127.678μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 13.981ms | 13.981μs | 11.111μs | 65.382μs | ░░░░░░░░░░ 0.0% |
| mulh | 1 000 | 13.862ms | 13.862μs | 11.191μs | 74.278μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 13.713ms | 13.713μs | 11.141μs | 62.616μs | ░░░░░░░░░░ 0.0% |
| mulhsu | 1 000 | 13.614ms | 13.614μs | 10.850μs | 330.075μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 13.089ms | 13.089μs | 10.820μs | 43.791μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 12.296ms | 12.296μs | 9.738μs | 43.802μs | ░░░░░░░░░░ 0.0% |
| mul | 1 000 | 11.710ms | 11.710μs | 9.468μs | 75.050μs | ░░░░░░░░░░ 0.0% |
| sra | 1 000 | 10.473ms | 10.473μs | 8.496μs | 33.923μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.2% · 350.616ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| read_word_float | 4 000 | 61.659ms | 15.415μs | 10.230μs | 68.277μs | ░░░░░░░░░░ 0.0% |
| read_word | 2 000 | 36.784ms | 18.392μs | 9.628μs | 60.683μs | ░░░░░░░░░░ 0.0% |
| write_half | 1 000 | 33.391ms | 33.391μs | 26.750μs | 81.582μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 23.903ms | 23.903μs | 19.697μs | 88.054μs | ░░░░░░░░░░ 0.0% |
| write_byte | 1 000 | 18.262ms | 18.262μs | 14.668μs | 97.281μs | ░░░░░░░░░░ 0.0% |
| read_byte | 2 000 | 16.769ms | 8.384μs | 5.821μs | 43.421μs | ░░░░░░░░░░ 0.0% |
| read_half | 2 000 | 16.698ms | 8.349μs | 5.671μs | 41.176μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 12.051ms | 12.051μs | 9.507μs | 44.573μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 131.099ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| compute_addr | 12 000 | 70.656ms | 5.888μs | 2.975μs | 49.061μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 17.131ms | 1.428μs | 0.571μs | 45.264μs | ░░░░░░░░░░ 0.0% |
| read_word_float | 4 000 | 17.018ms | 4.254μs | 1.553μs | 38.562μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 10.597ms | 3.532μs | 1.172μs | 33.182μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 7.757ms | 1.939μs | 0.621μs | 39.724μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 4.789ms | 0.599μs | 0.161μs | 33.502μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 3.150ms | 3.150μs | 1.823μs | 32.691μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 40.695ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 38.115ms | 38.115ms | 38.115ms | 38.115ms | ░░░░░░░░░░ 0.0% |
| build_frame | 1 | 1.459ms | 1.459ms | 1.459ms | 1.459ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.121ms | 1.121ms | 1.121ms | 1.121ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 21.423ms · 66 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 66 004 | 21.423ms | 0.325μs | 0.210μs | 31.929μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 21412.983ms | 21412.983ms | 21412.983ms | 21412.983ms |
| computer:reset | 1 | 39.106ms | 39.106ms | 39.106ms | 39.106ms |
| computer:screen/init_screen | 1 | 38.115ms | 38.115ms | 38.115ms | 38.115ms |
| computer:instruction/fsgnj.s | 1000 | 4388.675ms | 4.389ms | 3.945ms | 21.330ms |
| computer:instruction/fsgnjn.s | 1000 | 4144.163ms | 4.144ms | 3.722ms | 24.484ms |
| computer:instruction/fsgnjx.s | 1000 | 4086.428ms | 4.086ms | 3.677ms | 25.532ms |
| computer:instruction/fclass.s | 1000 | 2237.850ms | 2.238ms | 2.059ms | 5.661ms |
| computer:instruction/fmv.x.w | 1000 | 2017.490ms | 2.017ms | 1.803ms | 20.700ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 15961.805ms | 1.995ms | 1.715ms | 22.977ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 14081.156ms | 1.760ms | 1.543ms | 22.705ms |
| computer:screen/build_frame | 1 | 1.459ms | 1.459ms | 1.459ms | 1.459ms |
| computer:screen/build_floor | 1 | 1.121ms | 1.121ms | 1.121ms | 1.121ms |
| computer:instruction/divu | 1000 | 343.484ms | 343.484μs | 303.906μs | 3.824ms |
| computer:alu/int/divu | 1000 | 330.397ms | 330.397μs | 292.836μs | 3.812ms |
| computer:alu/int/div_rem_unsigned | 2000 | 605.287ms | 302.644μs | 251.658μs | 3.807ms |
| computer:instruction/remu | 1000 | 300.245ms | 300.245μs | 270.444μs | 562.228μs |
| computer:alu/int/remu | 1000 | 286.848ms | 286.848μs | 258.151μs | 541.779μs |
| computer:cycle/do_cycle | 76005 | 21213.965ms | 279.113μs | 11.361μs | 25.599ms |
| computer:cycle/run_predecoded | 76005 | 20270.383ms | 266.698μs | 3.176μs | 25.547ms |
| computer:instruction/fmv.w.x | 1000 | 149.542ms | 149.542μs | 113.181μs | 6.716ms |
| computer:alu/float/int_bits_to_float | 4000 | 554.498ms | 138.625μs | 102.942μs | 6.701ms |
| computer:instruction/fcvt.w.s | 1000 | 122.291ms | 122.291μs | 100.928μs | 280.092μs |
| computer:look_hit | 50 | 5.388ms | 107.755μs | 67.196μs | 195.445μs |
| computer:alu/int/shl | 97000 | 9666.596ms | 99.656μs | 28.734μs | 20.847ms |
| computer:instruction/fcvt.wu.s | 1000 | 96.783ms | 96.783μs | 78.786μs | 193.280μs |
| computer:instruction/bltu | 1000 | 89.775ms | 89.775μs | 75.010μs | 211.584μs |
| computer:tick | 2028 | 169.587ms | 83.623μs | 32.560μs | 481.347μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 79.671ms | 79.671μs | 65.923μs | 145.611μs |
| computer:instruction/sltu | 1000 | 64.880ms | 64.880μs | 53.981μs | 132.977μs |
| computer:instruction/xori | 1000 | 63.547ms | 63.547μs | 51.025μs | 165.799μs |
| computer:instruction/sltiu | 1000 | 62.728ms | 62.728μs | 53.099μs | 194.362μs |
| computer:instruction/fmin.s | 1000 | 60.472ms | 60.472μs | 39.063μs | 276.996μs |
| computer:instruction/bgeu | 1000 | 60.051ms | 60.051μs | 51.225μs | 152.555μs |
| computer:cycle/stdout/init_ascii | 1 | 60.012μs | 60.012μs | 60.012μs | 60.012μs |
| computer:alu/float/float_round_to_int | 2000 | 117.399ms | 58.700μs | 27.361μs | 179.956μs |
| computer:instruction/rem | 1000 | 56.147ms | 56.147μs | 43.641μs | 135.883μs |
| computer:instruction/jalr | 1001 | 55.739ms | 55.684μs | 24.035μs | 127.748μs |
| computer:alu/int/copy_negated_sign_bit | 1000 | 52.957ms | 52.957μs | 44.212μs | 114.574μs |
| computer:alu/int/compare_unsigned | 4000 | 210.138ms | 52.534μs | 38.351μs | 173.833μs |
| computer:alu/int/shr_u | 2000 | 102.007ms | 51.004μs | 36.137μs | 122.128μs |
| computer:instruction/sub | 1000 | 48.282ms | 48.282μs | 40.395μs | 111.858μs |
| computer:instruction/fcvt.s.w | 1000 | 47.867ms | 47.867μs | 29.275μs | 199.081μs |
| computer:instruction/xor | 1000 | 47.012ms | 47.012μs | 35.085μs | 142.746μs |
| computer:instruction/sh | 1000 | 44.901ms | 44.901μs | 36.739μs | 123.099μs |
| computer:instruction/lw | 2000 | 88.143ms | 44.072μs | 18.113μs | 254.544μs |
| computer:alu/int/xor | 2000 | 85.175ms | 42.588μs | 24.446μs | 138.788μs |
| computer:instruction/andi | 1000 | 38.915ms | 38.915μs | 32.841μs | 99.595μs |
| computer:alu/int/rem | 1000 | 37.796ms | 37.796μs | 29.785μs | 81.873μs |
| computer:alu/int/sub | 1000 | 35.775ms | 35.775μs | 29.545μs | 73.858μs |
| computer:instruction/fnmsub | 1000 | 35.685ms | 35.685μs | 28.764μs | 107.160μs |
| computer:instruction/sw | 1000 | 35.630ms | 35.630μs | 30.066μs | 100.327μs |
| computer:memory/write_half | 1000 | 33.391ms | 33.391μs | 26.750μs | 81.582μs |
| computer:alu/int/clear_bit0 | 1001 | 33.341ms | 33.308μs | 18.354μs | 68.377μs |
| computer:instruction/ori | 1000 | 31.832ms | 31.832μs | 22.132μs | 85.709μs |
| computer:instruction/or | 1000 | 31.210ms | 31.210μs | 22.803μs | 1.660ms |
| computer:instruction/and | 1000 | 30.859ms | 30.859μs | 21.090μs | 71.803μs |
| computer:instruction/sb | 1000 | 30.129ms | 30.129μs | 24.837μs | 300.350μs |
| computer:instruction/fnmadd | 1000 | 28.448ms | 28.448μs | 21.850μs | 70.552μs |
| computer:alu/int/mask_low_bits | 102000 | 2825.663ms | 27.703μs | 23.254μs | 20.649ms |
| computer:instruction/fmadd | 1000 | 25.923ms | 25.923μs | 20.187μs | 87.393μs |
| computer:instruction/fsw | 1000 | 25.235ms | 25.235μs | 20.058μs | 67.136μs |
| computer:instruction/fadd.s | 1000 | 24.840ms | 24.840μs | 18.575μs | 58.338μs |
| computer:instruction/fcvt.s.wu | 1000 | 24.049ms | 24.049μs | 19.597μs | 91.781μs |
| computer:alu/int/negate | 1000 | 23.925ms | 23.925μs | 19.767μs | 48.290μs |
| computer:memory/write_word | 1000 | 23.903ms | 23.903μs | 19.697μs | 88.054μs |
| computer:instruction/fmsub | 1000 | 23.318ms | 23.318μs | 18.765μs | 64.370μs |
| computer:instruction/feq.s | 1000 | 23.046ms | 23.046μs | 14.137μs | 245.858μs |
| computer:instruction/fmul.s | 1000 | 22.873ms | 22.873μs | 17.563μs | 74.298μs |
| computer:instruction/fdiv.s | 1000 | 22.779ms | 22.779μs | 18.344μs | 53.309μs |
| computer:alu/int/flip_sign_bit | 9000 | 201.978ms | 22.442μs | 15.859μs | 85.108μs |
| computer:alu/int/and | 2000 | 44.525ms | 22.262μs | 9.998μs | 74.329μs |
| computer:instruction/fsub.s | 1000 | 22.073ms | 22.073μs | 17.142μs | 67.015μs |
| computer:instruction/lh | 1000 | 21.480ms | 21.480μs | 17.953μs | 58.339μs |
| computer:instruction/div | 1000 | 21.378ms | 21.378μs | 16.992μs | 63.088μs |
| computer:instruction/lb | 1000 | 21.242ms | 21.242μs | 17.804μs | 60.042μs |
| computer:instruction/flw | 4000 | 78.950ms | 19.738μs | 11.642μs | 77.625μs |
| computer:alu/int/xor_sign_bit | 1000 | 19.361ms | 19.361μs | 16.120μs | 51.005μs |
| computer:alu/int/mod_pow2 | 294000 | 5474.977ms | 18.622μs | 15.619μs | 20.640ms |
| computer:memory/read_word | 2000 | 36.784ms | 18.392μs | 9.628μs | 60.683μs |
| computer:memory/write_byte | 1000 | 18.262ms | 18.262μs | 14.668μs | 97.281μs |
| computer:alu/int/copy_sign_bit | 1000 | 18.069ms | 18.069μs | 15.018μs | 56.345μs |
| computer:instruction/lhu | 1000 | 16.641ms | 16.641μs | 13.225μs | 49.212μs |
| computer:instruction/lbu | 1000 | 16.624ms | 16.624μs | 13.646μs | 62.256μs |
| computer:welcome | 1 | 16.461μs | 16.461μs | 16.461μs | 16.461μs |
| computer:instruction/fmax.s | 1000 | 15.435ms | 15.435μs | 10.470μs | 74.209μs |
| computer:memory/read_word_float | 4000 | 61.659ms | 15.415μs | 10.230μs | 68.277μs |
| computer:instruction/srl | 1000 | 15.047ms | 15.047μs | 12.333μs | 46.988μs |
| computer:instruction/sll | 1000 | 14.630ms | 14.630μs | 11.913μs | 51.967μs |
| computer:instruction/flt.s | 1000 | 14.161ms | 14.161μs | 11.551μs | 60.312μs |
| computer:instruction/mulhu | 1000 | 14.138ms | 14.138μs | 11.241μs | 127.678μs |
| computer:alu/int/not | 1000 | 14.025ms | 14.025μs | 11.221μs | 30.767μs |
| computer:instruction/add | 1000 | 13.981ms | 13.981μs | 11.111μs | 65.382μs |
| computer:instruction/mulh | 1000 | 13.862ms | 13.862μs | 11.191μs | 74.278μs |
| computer:instruction/slti | 1000 | 13.713ms | 13.713μs | 11.141μs | 62.616μs |
| computer:instruction/mulhsu | 1000 | 13.614ms | 13.614μs | 10.850μs | 330.075μs |
| computer:alu/float/bits_to_fraction | 4000 | 52.668ms | 13.167μs | 7.855μs | 56.595μs |
| computer:instruction/slt | 1000 | 13.089ms | 13.089μs | 10.820μs | 43.791μs |
| computer:instruction/fle.s | 1000 | 12.296ms | 12.296μs | 9.738μs | 43.802μs |
| computer:alu/int/or | 99000 | 1211.754ms | 12.240μs | 8.947μs | 16.616ms |
| computer:memory/write_word_float | 1000 | 12.051ms | 12.051μs | 9.507μs | 44.573μs |
| computer:alu/int/bitwise_op | 103000 | 1235.291ms | 11.993μs | 8.155μs | 16.615ms |
| computer:instruction/addi | 3003 | 35.757ms | 11.907μs | 3.316μs | 157.162μs |
| computer:instruction/mul | 1000 | 11.710ms | 11.710μs | 9.468μs | 75.050μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 10.939ms | 10.939μs | 8.787μs | 54.121μs |
| computer:instruction/sra | 1000 | 10.473ms | 10.473μs | 8.496μs | 33.923μs |
| computer:alu/int/div | 1000 | 9.334ms | 9.334μs | 6.732μs | 42.790μs |
| computer:memory/read_byte | 2000 | 16.769ms | 8.384μs | 5.821μs | 43.421μs |
| computer:memory/read_half | 2000 | 16.698ms | 8.349μs | 5.671μs | 41.176μs |
| computer:alu/int/hw_add | 25000 | 192.633ms | 7.705μs | 4.288μs | 53.589μs |
| computer:alu/float/float_add | 9000 | 68.952ms | 7.661μs | 2.935μs | 6.426ms |
| computer:alu/float/float_neg | 3000 | 22.237ms | 7.412μs | 2.615μs | 45.494μs |
| computer:alu/float/int_bits_to_float_apply_sign | 4000 | 25.505ms | 6.376μs | 2.064μs | 51.877μs |
| computer:memory/__internal/compute_addr | 12000 | 70.656ms | 5.888μs | 2.975μs | 49.061μs |
| computer:cycle/input/write_keys_to_memory | 76005 | 446.984ms | 5.881μs | 3.947μs | 112.800μs |
| computer:alu/int/hw_sub | 606000 | 3135.064ms | 5.173μs | 3.858μs | 19.339ms |
| computer:alu/float/float_div | 18000 | 92.947ms | 5.164μs | 2.695μs | 55.413μs |
| computer:alu/float/float_floor | 4000 | 17.753ms | 4.438μs | 2.315μs | 38.211μs |
| computer:memory/__internal/read_word_float | 4000 | 17.018ms | 4.254μs | 1.553μs | 38.562μs |
| computer:alu/float/float_to_int_trunc | 5000 | 20.716ms | 4.143μs | 2.394μs | 18.163μs |
| computer:alu/float/int_to_float | 4000 | 16.492ms | 4.123μs | 1.944μs | 21.530μs |
| computer:alu/float/float_sub | 120000 | 488.309ms | 4.069μs | 2.775μs | 51.967μs |
| computer:alu/int/low31 | 203001 | 758.759ms | 3.738μs | 3.035μs | 16.984ms |
| computer:alu/float/float_mul | 197000 | 710.051ms | 3.604μs | 2.685μs | 117.278μs |
| computer:memory/__internal/write_word | 3000 | 10.597ms | 3.532μs | 1.172μs | 33.182μs |
| computer:alu/int/hw_mul | 392001 | 1372.076ms | 3.500μs | 2.394μs | 20.554ms |
| computer:memory/__internal/write_word_float | 1000 | 3.150ms | 3.150μs | 1.823μs | 32.691μs |
| computer:alu/int/hw_div | 394001 | 1160.687ms | 2.946μs | 2.424μs | 20.318ms |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 18.972ms | 2.371μs | 0.741μs | 39.152μs |
| computer:memory/__internal/check_code_write | 4000 | 7.757ms | 1.939μs | 0.621μs | 39.724μs |
| computer:alu/int/add | 17004 | 25.175ms | 1.481μs | 0.791μs | 43.150μs |
| computer:memory/__internal/read_word | 12000 | 17.131ms | 1.428μs | 0.571μs | 45.264μs |
| computer:alu/int/pow2 | 487000 | 319.370ms | 0.656μs | 0.521μs | 41.889μs |
| computer:memory/__internal/maybe_materialize | 8000 | 4.789ms | 0.599μs | 0.161μs | 33.502μs |
| computer:debug/print_log | 66004 | 21.423ms | 0.325μs | 0.210μs | 31.929μs |
| computer:alu/stack/pop | 2626004 | 824.609ms | 0.314μs | 0.250μs | 44.152μs |
| computer:alu/stack/push | 2626004 | 791.252ms | 0.301μs | 0.240μs | 92.372μs |
