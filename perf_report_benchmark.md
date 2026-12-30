# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 146619.255ms · 8 845 439 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| tick | 133 | 58.616ms | 440.722μs | 324.825μs | 893.133μs | ░░░░░░░░░░ 0.0% |
| reset | 1 | 35.814ms | 35.814ms | 35.814ms | 35.814ms | ░░░░░░░░░░ 0.0% |
| look_hit | 133 | 14.603ms | 109.799μs | 57.027μs | 256.248μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▍░░░░░ 43.4% · 63640.076ms · 8 503 016 calls</summary>
<blockquote>
<details open>
<summary><b>float</b> — ██▎░░░░░░░ 22.3% · 32643.983ms · 400 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 16152.760ms | 2.019ms | 1.770ms | 18.206ms | █▏░░░░░░░░ 11.0% |
| extract_mantissa_bits | 8 000 | 14144.615ms | 1.768ms | 1.555ms | 17.848ms | █░░░░░░░░░ 9.6% |
| float_mul | 197 000 | 693.210ms | 3.519μs | 2.715μs | 104.906μs | ░░░░░░░░░░ 0.5% |
| int_bits_to_float | 4 000 | 610.196ms | 152.549μs | 120.023μs | 317.401μs | ░░░░░░░░░░ 0.4% |
| float_sub | 120 000 | 481.817ms | 4.015μs | 2.745μs | 2.790ms | ░░░░░░░░░░ 0.3% |
| float_round_to_int | 2 000 | 120.818ms | 60.409μs | 28.734μs | 172.291μs | ░░░░░░░░░░ 0.1% |
| float_div | 18 000 | 104.035ms | 5.780μs | 2.715μs | 74.639μs | ░░░░░░░░░░ 0.1% |
| float_to_unsigned_int | 1 000 | 82.214ms | 82.214μs | 69.409μs | 155.910μs | ░░░░░░░░░░ 0.1% |
| float_add | 9 000 | 63.748ms | 7.083μs | 2.795μs | 46.607μs | ░░░░░░░░░░ 0.0% |
| bits_to_fraction | 4 000 | 58.197ms | 14.549μs | 11.141μs | 52.679μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 4 000 | 28.144ms | 7.036μs | 3.005μs | 49.612μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 20.268ms | 4.054μs | 2.394μs | 41.537μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 20.252ms | 6.751μs | 2.444μs | 39.634μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 17.513ms | 4.378μs | 2.334μs | 45.275μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 17.439ms | 4.360μs | 1.964μs | 38.231μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 17.313ms | 2.164μs | 0.861μs | 42.680μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 11.442ms | 11.442μs | 8.676μs | 46.486μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>int</b> — ██░░░░░░░░ 20.0% · 29385.852ms · 2 851 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 97 000 | 9577.887ms | 98.741μs | 28.884μs | 16.166ms | ▋░░░░░░░░░ 6.5% |
| mod_pow2 | 294 000 | 5386.912ms | 18.323μs | 15.609μs | 13.872ms | ▍░░░░░░░░░ 3.7% |
| hw_sub | 606 000 | 3064.064ms | 5.056μs | 3.817μs | 10.437ms | ▎░░░░░░░░░ 2.1% |
| mask_low_bits | 102 000 | 2811.395ms | 27.563μs | 23.283μs | 184.032μs | ▎░░░░░░░░░ 1.9% |
| bitwise_op | 103 000 | 1380.142ms | 13.399μs | 8.135μs | 11.839ms | ▏░░░░░░░░░ 0.9% |
| hw_mul | 392 001 | 1354.389ms | 3.455μs | 2.404μs | 151.482μs | ▏░░░░░░░░░ 0.9% |
| or | 99 000 | 1350.214ms | 13.639μs | 8.927μs | 11.840ms | ▏░░░░░░░░░ 0.9% |
| hw_div | 394 001 | 1138.006ms | 2.888μs | 2.434μs | 59.781μs | ▏░░░░░░░░░ 0.8% |
| low31 | 203 001 | 729.865ms | 3.595μs | 3.015μs | 48.460μs | ░░░░░░░░░░ 0.5% |
| div_rem_unsigned | 2 000 | 574.659ms | 287.330μs | 243.553μs | 536.961μs | ░░░░░░░░░░ 0.4% |
| pow2 | 487 000 | 317.573ms | 0.652μs | 0.541μs | 44.904μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 311.938ms | 311.938μs | 287.575μs | 543.563μs | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 274.592ms | 274.592μs | 249.274μs | 473.582μs | ░░░░░░░░░░ 0.2% |
| hw_add | 25 000 | 220.047ms | 8.802μs | 4.157μs | 65.431μs | ░░░░░░░░░░ 0.2% |
| compare_unsigned | 4 000 | 197.771ms | 49.443μs | 36.568μs | 122.068μs | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 000 | 190.610ms | 21.179μs | 15.269μs | 75.961μs | ░░░░░░░░░░ 0.1% |
| shr_u | 2 000 | 103.653ms | 51.827μs | 36.659μs | 114.223μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 87.802ms | 43.901μs | 24.345μs | 158.455μs | ░░░░░░░░░░ 0.1% |
| copy_negated_sign_bit | 1 000 | 53.263ms | 53.263μs | 46.496μs | 122.077μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 48.629ms | 24.314μs | 14.907μs | 71.043μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 38.711ms | 38.711μs | 29.846μs | 102.752μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 33.710ms | 33.677μs | 18.534μs | 77.525μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 31.804ms | 31.804μs | 27.311μs | 70.993μs | ░░░░░░░░░░ 0.0% |
| add | 17 004 | 27.383ms | 1.610μs | 0.792μs | 41.127μs | ░░░░░░░░░░ 0.0% |
| negate | 1 000 | 20.678ms | 20.678μs | 17.753μs | 59.752μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 20.554ms | 20.554μs | 17.283μs | 57.066μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 17.421ms | 17.421μs | 15.028μs | 36.257μs | ░░░░░░░░░░ 0.0% |
| not | 1 000 | 11.970ms | 11.970μs | 10.229μs | 28.023μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 10.208ms | 10.208μs | 7.063μs | 47.409μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 1610.241ms · 5 252 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 2 626 004 | 816.056ms | 0.311μs | 0.250μs | 43.721μs | ░░░░░░░░░░ 0.6% |
| push | 2 626 004 | 794.185ms | 0.302μs | 0.240μs | 47.859μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▉░░░░░░░ 28.3% · 41518.475ms · 152 144 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 20979.368ms | 276.026μs | 6.883μs | 20.819ms | █▍░░░░░░░░ 14.3% |
| run_predecoded | 76 005 | 20528.571ms | 270.095μs | 3.496μs | 20.768ms | █▍░░░░░░░░ 14.0% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.0% · 10.472ms · 133 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 133 | 10.472ms | 78.735μs | 54.011μs | 194.002μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 63.278μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 63.278μs | 63.278μs | 63.278μs | 63.278μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▌░░░░░░░░ 14.4% · 21153.220ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 21153.220ms | 21153.220ms | 21153.220ms | 21153.220ms | █▌░░░░░░░░ 14.4% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.5% · 19792.283ms · 66 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 4370.279ms | 4.370ms | 4.018ms | 19.761ms | ▎░░░░░░░░░ 3.0% |
| fsgnjn.s | 1 000 | 4235.453ms | 4.235ms | 3.938ms | 20.747ms | ▎░░░░░░░░░ 2.9% |
| fsgnjx.s | 1 000 | 4184.889ms | 4.185ms | 3.870ms | 18.295ms | ▎░░░░░░░░░ 2.9% |
| fclass.s | 1 000 | 2281.938ms | 2.282ms | 2.091ms | 3.891ms | ▏░░░░░░░░░ 1.6% |
| fmv.x.w | 1 000 | 2067.858ms | 2.068ms | 1.897ms | 17.271ms | ▏░░░░░░░░░ 1.4% |
| divu | 1 000 | 324.110ms | 324.110μs | 298.696μs | 566.915μs | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 287.792ms | 287.792μs | 261.497μs | 488.159μs | ░░░░░░░░░░ 0.2% |
| fmv.w.x | 1 000 | 161.345ms | 161.345μs | 129.842μs | 318.574μs | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 122.732ms | 122.732μs | 100.887μs | 245.748μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 99.966ms | 49.983μs | 17.513μs | 185.406μs | ░░░░░░░░░░ 0.1% |
| fcvt.wu.s | 1 000 | 99.086ms | 99.086μs | 81.872μs | 210.922μs | ░░░░░░░░░░ 0.1% |
| bltu | 1 000 | 87.865ms | 87.865μs | 76.843μs | 191.767μs | ░░░░░░░░░░ 0.1% |
| flw | 4 000 | 73.073ms | 18.268μs | 11.001μs | 89.837μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 69.694ms | 69.694μs | 50.845μs | 318.413μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 63.738ms | 63.738μs | 52.147μs | 132.837μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 60.159ms | 60.159μs | 32.220μs | 152.434μs | ░░░░░░░░░░ 0.0% |
| sltu | 1 000 | 60.139ms | 60.139μs | 50.434μs | 156.081μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 59.384ms | 59.384μs | 50.845μs | 140.873μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 58.027ms | 58.027μs | 45.745μs | 150.520μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 57.604ms | 57.546μs | 24.685μs | 127.307μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 56.934ms | 56.934μs | 50.123μs | 152.724μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 48.477ms | 48.477μs | 34.775μs | 192.979μs | ░░░░░░░░░░ 0.0% |
| sh | 1 000 | 45.048ms | 45.048μs | 37.319μs | 85.529μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 43.780ms | 43.780μs | 38.001μs | 110.085μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 39.545ms | 39.545μs | 33.583μs | 123.350μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 38.214ms | 38.214μs | 26.299μs | 150.651μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 37.280ms | 37.280μs | 30.267μs | 110.907μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 35.624ms | 11.863μs | 2.985μs | 152.724μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 34.760ms | 34.760μs | 21.580μs | 104.254μs | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 33.752ms | 33.752μs | 26.058μs | 71.703μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 31.063ms | 31.063μs | 26.740μs | 70.271μs | ░░░░░░░░░░ 0.0% |
| sb | 1 000 | 29.133ms | 29.133μs | 23.814μs | 106.298μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 25.177ms | 25.177μs | 19.927μs | 95.959μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 25.027ms | 25.027μs | 20.038μs | 73.637μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 24.340ms | 24.340μs | 20.608μs | 67.626μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 24.179ms | 24.179μs | 19.637μs | 62.176μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 23.776ms | 23.776μs | 16.360μs | 124.762μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 22.456ms | 22.456μs | 19.075μs | 58.780μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 22.308ms | 22.308μs | 18.584μs | 161.330μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 21.931ms | 21.931μs | 17.623μs | 60.593μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 21.408ms | 21.408μs | 15.829μs | 39.073μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 20.630ms | 20.630μs | 16.280μs | 82.274μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 20.470ms | 20.470μs | 17.202μs | 74.058μs | ░░░░░░░░░░ 0.0% |
| lh | 1 000 | 20.290ms | 20.290μs | 17.212μs | 100.127μs | ░░░░░░░░░░ 0.0% |
| lb | 1 000 | 19.495ms | 19.495μs | 16.791μs | 47.969μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 15.253ms | 15.253μs | 11.301μs | 62.556μs | ░░░░░░░░░░ 0.0% |
| srl | 1 000 | 14.771ms | 14.771μs | 11.923μs | 60.212μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 14.743ms | 14.743μs | 12.373μs | 53.811μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 14.427ms | 14.427μs | 12.423μs | 44.583μs | ░░░░░░░░░░ 0.0% |
| sll | 1 000 | 14.381ms | 14.381μs | 11.712μs | 56.756μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 14.219ms | 14.219μs | 11.081μs | 80.359μs | ░░░░░░░░░░ 0.0% |
| mulhu | 1 000 | 14.039ms | 14.039μs | 11.902μs | 52.758μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 13.510ms | 13.510μs | 11.151μs | 53.379μs | ░░░░░░░░░░ 0.0% |
| mulh | 1 000 | 13.233ms | 13.233μs | 11.091μs | 45.976μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 13.226ms | 13.226μs | 10.970μs | 62.026μs | ░░░░░░░░░░ 0.0% |
| mulhsu | 1 000 | 13.032ms | 13.032μs | 10.620μs | 50.323μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 12.593ms | 12.593μs | 10.359μs | 45.745μs | ░░░░░░░░░░ 0.0% |
| mul | 1 000 | 12.375ms | 12.375μs | 10.058μs | 50.955μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 12.036ms | 12.036μs | 9.878μs | 44.683μs | ░░░░░░░░░░ 0.0% |
| sra | 1 000 | 10.216ms | 10.216μs | 8.386μs | 23.313μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.2% · 346.065ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| read_word_float | 4 000 | 58.799ms | 14.700μs | 9.738μs | 79.678μs | ░░░░░░░░░░ 0.0% |
| read_word | 2 000 | 36.718ms | 18.359μs | 9.117μs | 57.918μs | ░░░░░░░░░░ 0.0% |
| write_half | 1 000 | 33.885ms | 33.885μs | 27.952μs | 72.164μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 25.912ms | 25.912μs | 19.857μs | 98.654μs | ░░░░░░░░░░ 0.0% |
| write_byte | 1 000 | 17.936ms | 17.936μs | 14.367μs | 60.213μs | ░░░░░░░░░░ 0.0% |
| read_half | 2 000 | 15.196ms | 7.598μs | 5.370μs | 45.534μs | ░░░░░░░░░░ 0.0% |
| read_byte | 2 000 | 14.367ms | 7.183μs | 5.219μs | 36.748μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 12.229ms | 12.229μs | 9.378μs | 41.748μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 131.023ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| compute_addr | 12 000 | 69.150ms | 5.763μs | 2.845μs | 45.214μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 17.728ms | 1.477μs | 0.571μs | 37.029μs | ░░░░░░░░░░ 0.0% |
| read_word_float | 4 000 | 17.316ms | 4.329μs | 1.623μs | 51.736μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 10.935ms | 3.645μs | 1.172μs | 15.038μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 7.809ms | 1.952μs | 0.611μs | 11.762μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 4.961ms | 0.620μs | 0.161μs | 6.191μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 3.124ms | 3.124μs | 2.014μs | 8.716μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 37.099ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 34.746ms | 34.746ms | 34.746ms | 34.746ms | ░░░░░░░░░░ 0.0% |
| build_frame | 1 | 1.347ms | 1.347ms | 1.347ms | 1.347ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.006ms | 1.006ms | 1.006ms | 1.006ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 23.004ms · 66 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 66 004 | 23.004ms | 0.349μs | 0.200μs | 38.261μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 21153.220ms | 21153.220ms | 21153.220ms | 21153.220ms |
| computer:reset | 1 | 35.814ms | 35.814ms | 35.814ms | 35.814ms |
| computer:screen/init_screen | 1 | 34.746ms | 34.746ms | 34.746ms | 34.746ms |
| computer:instruction/fsgnj.s | 1000 | 4370.279ms | 4.370ms | 4.018ms | 19.761ms |
| computer:instruction/fsgnjn.s | 1000 | 4235.453ms | 4.235ms | 3.938ms | 20.747ms |
| computer:instruction/fsgnjx.s | 1000 | 4184.889ms | 4.185ms | 3.870ms | 18.295ms |
| computer:instruction/fclass.s | 1000 | 2281.938ms | 2.282ms | 2.091ms | 3.891ms |
| computer:instruction/fmv.x.w | 1000 | 2067.858ms | 2.068ms | 1.897ms | 17.271ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 16152.760ms | 2.019ms | 1.770ms | 18.206ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 14144.615ms | 1.768ms | 1.555ms | 17.848ms |
| computer:screen/build_frame | 1 | 1.347ms | 1.347ms | 1.347ms | 1.347ms |
| computer:screen/build_floor | 1 | 1.006ms | 1.006ms | 1.006ms | 1.006ms |
| computer:tick | 133 | 58.616ms | 440.722μs | 324.825μs | 893.133μs |
| computer:instruction/divu | 1000 | 324.110ms | 324.110μs | 298.696μs | 566.915μs |
| computer:alu/int/divu | 1000 | 311.938ms | 311.938μs | 287.575μs | 543.563μs |
| computer:instruction/remu | 1000 | 287.792ms | 287.792μs | 261.497μs | 488.159μs |
| computer:alu/int/div_rem_unsigned | 2000 | 574.659ms | 287.330μs | 243.553μs | 536.961μs |
| computer:cycle/do_cycle | 76005 | 20979.368ms | 276.026μs | 6.883μs | 20.819ms |
| computer:alu/int/remu | 1000 | 274.592ms | 274.592μs | 249.274μs | 473.582μs |
| computer:cycle/run_predecoded | 76005 | 20528.571ms | 270.095μs | 3.496μs | 20.768ms |
| computer:instruction/fmv.w.x | 1000 | 161.345ms | 161.345μs | 129.842μs | 318.574μs |
| computer:alu/float/int_bits_to_float | 4000 | 610.196ms | 152.549μs | 120.023μs | 317.401μs |
| computer:instruction/fcvt.w.s | 1000 | 122.732ms | 122.732μs | 100.887μs | 245.748μs |
| computer:look_hit | 133 | 14.603ms | 109.799μs | 57.027μs | 256.248μs |
| computer:instruction/fcvt.wu.s | 1000 | 99.086ms | 99.086μs | 81.872μs | 210.922μs |
| computer:alu/int/shl | 97000 | 9577.887ms | 98.741μs | 28.884μs | 16.166ms |
| computer:instruction/bltu | 1000 | 87.865ms | 87.865μs | 76.843μs | 191.767μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 82.214ms | 82.214μs | 69.409μs | 155.910μs |
| computer:cycle/input/write_keys_to_memory | 133 | 10.472ms | 78.735μs | 54.011μs | 194.002μs |
| computer:instruction/fmin.s | 1000 | 69.694ms | 69.694μs | 50.845μs | 318.413μs |
| computer:instruction/xori | 1000 | 63.738ms | 63.738μs | 52.147μs | 132.837μs |
| computer:cycle/stdout/init_ascii | 1 | 63.278μs | 63.278μs | 63.278μs | 63.278μs |
| computer:alu/float/float_round_to_int | 2000 | 120.818ms | 60.409μs | 28.734μs | 172.291μs |
| computer:instruction/fcvt.s.w | 1000 | 60.159ms | 60.159μs | 32.220μs | 152.434μs |
| computer:instruction/sltu | 1000 | 60.139ms | 60.139μs | 50.434μs | 156.081μs |
| computer:instruction/sltiu | 1000 | 59.384ms | 59.384μs | 50.845μs | 140.873μs |
| computer:instruction/rem | 1000 | 58.027ms | 58.027μs | 45.745μs | 150.520μs |
| computer:instruction/jalr | 1001 | 57.604ms | 57.546μs | 24.685μs | 127.307μs |
| computer:instruction/bgeu | 1000 | 56.934ms | 56.934μs | 50.123μs | 152.724μs |
| computer:alu/int/copy_negated_sign_bit | 1000 | 53.263ms | 53.263μs | 46.496μs | 122.077μs |
| computer:alu/int/shr_u | 2000 | 103.653ms | 51.827μs | 36.659μs | 114.223μs |
| computer:instruction/lw | 2000 | 99.966ms | 49.983μs | 17.513μs | 185.406μs |
| computer:alu/int/compare_unsigned | 4000 | 197.771ms | 49.443μs | 36.568μs | 122.068μs |
| computer:instruction/xor | 1000 | 48.477ms | 48.477μs | 34.775μs | 192.979μs |
| computer:instruction/sh | 1000 | 45.048ms | 45.048μs | 37.319μs | 85.529μs |
| computer:alu/int/xor | 2000 | 87.802ms | 43.901μs | 24.345μs | 158.455μs |
| computer:instruction/sub | 1000 | 43.780ms | 43.780μs | 38.001μs | 110.085μs |
| computer:instruction/andi | 1000 | 39.545ms | 39.545μs | 33.583μs | 123.350μs |
| computer:alu/int/rem | 1000 | 38.711ms | 38.711μs | 29.846μs | 102.752μs |
| computer:instruction/ori | 1000 | 38.214ms | 38.214μs | 26.299μs | 150.651μs |
| computer:instruction/sw | 1000 | 37.280ms | 37.280μs | 30.267μs | 110.907μs |
| computer:instruction/or | 1000 | 34.760ms | 34.760μs | 21.580μs | 104.254μs |
| computer:memory/write_half | 1000 | 33.885ms | 33.885μs | 27.952μs | 72.164μs |
| computer:instruction/and | 1000 | 33.752ms | 33.752μs | 26.058μs | 71.703μs |
| computer:alu/int/clear_bit0 | 1001 | 33.710ms | 33.677μs | 18.534μs | 77.525μs |
| computer:alu/int/sub | 1000 | 31.804ms | 31.804μs | 27.311μs | 70.993μs |
| computer:instruction/fnmsub | 1000 | 31.063ms | 31.063μs | 26.740μs | 70.271μs |
| computer:instruction/sb | 1000 | 29.133ms | 29.133μs | 23.814μs | 106.298μs |
| computer:alu/int/mask_low_bits | 102000 | 2811.395ms | 27.563μs | 23.283μs | 184.032μs |
| computer:memory/write_word | 1000 | 25.912ms | 25.912μs | 19.857μs | 98.654μs |
| computer:instruction/fcvt.s.wu | 1000 | 25.177ms | 25.177μs | 19.927μs | 95.959μs |
| computer:instruction/fsw | 1000 | 25.027ms | 25.027μs | 20.038μs | 73.637μs |
| computer:instruction/fnmadd | 1000 | 24.340ms | 24.340μs | 20.608μs | 67.626μs |
| computer:alu/int/and | 2000 | 48.629ms | 24.314μs | 14.907μs | 71.043μs |
| computer:instruction/fadd.s | 1000 | 24.179ms | 24.179μs | 19.637μs | 62.176μs |
| computer:instruction/feq.s | 1000 | 23.776ms | 23.776μs | 16.360μs | 124.762μs |
| computer:instruction/fdiv.s | 1000 | 22.456ms | 22.456μs | 19.075μs | 58.780μs |
| computer:instruction/fmadd | 1000 | 22.308ms | 22.308μs | 18.584μs | 161.330μs |
| computer:instruction/div | 1000 | 21.931ms | 21.931μs | 17.623μs | 60.593μs |
| computer:instruction/fmul.s | 1000 | 21.408ms | 21.408μs | 15.829μs | 39.073μs |
| computer:alu/int/flip_sign_bit | 9000 | 190.610ms | 21.179μs | 15.269μs | 75.961μs |
| computer:alu/int/negate | 1000 | 20.678ms | 20.678μs | 17.753μs | 59.752μs |
| computer:instruction/fsub.s | 1000 | 20.630ms | 20.630μs | 16.280μs | 82.274μs |
| computer:alu/int/xor_sign_bit | 1000 | 20.554ms | 20.554μs | 17.283μs | 57.066μs |
| computer:instruction/fmsub | 1000 | 20.470ms | 20.470μs | 17.202μs | 74.058μs |
| computer:instruction/lh | 1000 | 20.290ms | 20.290μs | 17.212μs | 100.127μs |
| computer:instruction/lb | 1000 | 19.495ms | 19.495μs | 16.791μs | 47.969μs |
| computer:memory/read_word | 2000 | 36.718ms | 18.359μs | 9.117μs | 57.918μs |
| computer:alu/int/mod_pow2 | 294000 | 5386.912ms | 18.323μs | 15.609μs | 13.872ms |
| computer:instruction/flw | 4000 | 73.073ms | 18.268μs | 11.001μs | 89.837μs |
| computer:memory/write_byte | 1000 | 17.936ms | 17.936μs | 14.367μs | 60.213μs |
| computer:alu/int/copy_sign_bit | 1000 | 17.421ms | 17.421μs | 15.028μs | 36.257μs |
| computer:instruction/fmax.s | 1000 | 15.253ms | 15.253μs | 11.301μs | 62.556μs |
| computer:instruction/srl | 1000 | 14.771ms | 14.771μs | 11.923μs | 60.212μs |
| computer:instruction/lhu | 1000 | 14.743ms | 14.743μs | 12.373μs | 53.811μs |
| computer:memory/read_word_float | 4000 | 58.799ms | 14.700μs | 9.738μs | 79.678μs |
| computer:alu/float/bits_to_fraction | 4000 | 58.197ms | 14.549μs | 11.141μs | 52.679μs |
| computer:instruction/lbu | 1000 | 14.427ms | 14.427μs | 12.423μs | 44.583μs |
| computer:instruction/sll | 1000 | 14.381ms | 14.381μs | 11.712μs | 56.756μs |
| computer:instruction/add | 1000 | 14.219ms | 14.219μs | 11.081μs | 80.359μs |
| computer:instruction/mulhu | 1000 | 14.039ms | 14.039μs | 11.902μs | 52.758μs |
| computer:alu/int/or | 99000 | 1350.214ms | 13.639μs | 8.927μs | 11.840ms |
| computer:instruction/flt.s | 1000 | 13.510ms | 13.510μs | 11.151μs | 53.379μs |
| computer:alu/int/bitwise_op | 103000 | 1380.142ms | 13.399μs | 8.135μs | 11.839ms |
| computer:instruction/mulh | 1000 | 13.233ms | 13.233μs | 11.091μs | 45.976μs |
| computer:instruction/slti | 1000 | 13.226ms | 13.226μs | 10.970μs | 62.026μs |
| computer:instruction/mulhsu | 1000 | 13.032ms | 13.032μs | 10.620μs | 50.323μs |
| computer:instruction/slt | 1000 | 12.593ms | 12.593μs | 10.359μs | 45.745μs |
| computer:instruction/mul | 1000 | 12.375ms | 12.375μs | 10.058μs | 50.955μs |
| computer:memory/write_word_float | 1000 | 12.229ms | 12.229μs | 9.378μs | 41.748μs |
| computer:instruction/fle.s | 1000 | 12.036ms | 12.036μs | 9.878μs | 44.683μs |
| computer:alu/int/not | 1000 | 11.970ms | 11.970μs | 10.229μs | 28.023μs |
| computer:instruction/addi | 3003 | 35.624ms | 11.863μs | 2.985μs | 152.724μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 11.442ms | 11.442μs | 8.676μs | 46.486μs |
| computer:instruction/sra | 1000 | 10.216ms | 10.216μs | 8.386μs | 23.313μs |
| computer:alu/int/div | 1000 | 10.208ms | 10.208μs | 7.063μs | 47.409μs |
| computer:alu/int/hw_add | 25000 | 220.047ms | 8.802μs | 4.157μs | 65.431μs |
| computer:memory/read_half | 2000 | 15.196ms | 7.598μs | 5.370μs | 45.534μs |
| computer:memory/read_byte | 2000 | 14.367ms | 7.183μs | 5.219μs | 36.748μs |
| computer:alu/float/float_add | 9000 | 63.748ms | 7.083μs | 2.795μs | 46.607μs |
| computer:alu/float/int_bits_to_float_apply_sign | 4000 | 28.144ms | 7.036μs | 3.005μs | 49.612μs |
| computer:alu/float/float_neg | 3000 | 20.252ms | 6.751μs | 2.444μs | 39.634μs |
| computer:alu/float/float_div | 18000 | 104.035ms | 5.780μs | 2.715μs | 74.639μs |
| computer:memory/__internal/compute_addr | 12000 | 69.150ms | 5.763μs | 2.845μs | 45.214μs |
| computer:alu/int/hw_sub | 606000 | 3064.064ms | 5.056μs | 3.817μs | 10.437ms |
| computer:alu/float/float_floor | 4000 | 17.513ms | 4.378μs | 2.334μs | 45.275μs |
| computer:alu/float/int_to_float | 4000 | 17.439ms | 4.360μs | 1.964μs | 38.231μs |
| computer:memory/__internal/read_word_float | 4000 | 17.316ms | 4.329μs | 1.623μs | 51.736μs |
| computer:alu/float/float_to_int_trunc | 5000 | 20.268ms | 4.054μs | 2.394μs | 41.537μs |
| computer:alu/float/float_sub | 120000 | 481.817ms | 4.015μs | 2.745μs | 2.790ms |
| computer:memory/__internal/write_word | 3000 | 10.935ms | 3.645μs | 1.172μs | 15.038μs |
| computer:alu/int/low31 | 203001 | 729.865ms | 3.595μs | 3.015μs | 48.460μs |
| computer:alu/float/float_mul | 197000 | 693.210ms | 3.519μs | 2.715μs | 104.906μs |
| computer:alu/int/hw_mul | 392001 | 1354.389ms | 3.455μs | 2.404μs | 151.482μs |
| computer:memory/__internal/write_word_float | 1000 | 3.124ms | 3.124μs | 2.014μs | 8.716μs |
| computer:alu/int/hw_div | 394001 | 1138.006ms | 2.888μs | 2.434μs | 59.781μs |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 17.313ms | 2.164μs | 0.861μs | 42.680μs |
| computer:memory/__internal/check_code_write | 4000 | 7.809ms | 1.952μs | 0.611μs | 11.762μs |
| computer:alu/int/add | 17004 | 27.383ms | 1.610μs | 0.792μs | 41.127μs |
| computer:memory/__internal/read_word | 12000 | 17.728ms | 1.477μs | 0.571μs | 37.029μs |
| computer:alu/int/pow2 | 487000 | 317.573ms | 0.652μs | 0.541μs | 44.904μs |
| computer:memory/__internal/maybe_materialize | 8000 | 4.961ms | 0.620μs | 0.161μs | 6.191μs |
| computer:debug/print_log | 66004 | 23.004ms | 0.349μs | 0.200μs | 38.261μs |
| computer:alu/stack/pop | 2626004 | 816.056ms | 0.311μs | 0.250μs | 43.721μs |
| computer:alu/stack/push | 2626004 | 794.185ms | 0.302μs | 0.240μs | 47.859μs |
