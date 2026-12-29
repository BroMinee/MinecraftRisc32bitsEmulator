# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 226452.342ms · 13 846 123 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| reset | 1 | 75.920ms | 75.920ms | 75.920ms | 75.920ms | ░░░░░░░░░░ 0.0% |
| tick | 80 | 7.026ms | 87.825μs | 78.045μs | 130.552μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▍░░░░░ 43.4% · 98197.418ms · 13 422 016 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — ██▊░░░░░░░ 27.5% · 62295.755ms · 4 705 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 125 000 | 12417.530ms | 99.340μs | 27.621μs | 34.826ms | ▌░░░░░░░░░ 5.5% |
| mod_pow2 | 455 000 | 8381.446ms | 18.421μs | 15.148μs | 34.688ms | ▍░░░░░░░░░ 3.7% |
| mul_unsigned_64 | 4 000 | 7583.324ms | 1.896ms | 1.635ms | 34.709ms | ▍░░░░░░░░░ 3.3% |
| mask_low_bits | 209 000 | 5694.808ms | 27.248μs | 22.271μs | 32.590ms | ▎░░░░░░░░░ 2.5% |
| hw_sub | 865 000 | 4363.616ms | 5.045μs | 3.737μs | 31.357ms | ▎░░░░░░░░░ 1.9% |
| hw_mul | 708 001 | 2259.759ms | 3.192μs | 2.144μs | 123.420μs | ▏░░░░░░░░░ 1.0% |
| mul_unsigned_64_step | 64 000 | 2174.852ms | 33.982μs | 26.750μs | 5.273ms | ▏░░░░░░░░░ 1.0% |
| hw_div | 677 001 | 1971.693ms | 2.912μs | 2.344μs | 32.400ms | ▏░░░░░░░░░ 0.9% |
| mul | 1 000 | 1934.705ms | 1.935ms | 1.732ms | 34.715ms | ▏░░░░░░░░░ 0.9% |
| mulh | 1 000 | 1927.220ms | 1.927ms | 1.715ms | 32.870ms | ▏░░░░░░░░░ 0.9% |
| mulhsu | 1 000 | 1903.431ms | 1.903ms | 1.695ms | 5.883ms | ▏░░░░░░░░░ 0.8% |
| mulhu | 1 000 | 1872.324ms | 1.872ms | 1.637ms | 7.362ms | ▏░░░░░░░░░ 0.8% |
| shr_u | 34 000 | 1719.912ms | 50.586μs | 28.032μs | 30.932ms | ▏░░░░░░░░░ 0.8% |
| bitwise_op | 103 000 | 1464.127ms | 14.215μs | 8.196μs | 33.313ms | ▏░░░░░░░░░ 0.6% |
| or | 99 000 | 1371.723ms | 13.856μs | 8.947μs | 5.057ms | ░░░░░░░░░░ 0.6% |
| low31 | 366 001 | 1333.921ms | 3.645μs | 2.945μs | 29.323ms | ░░░░░░░░░░ 0.6% |
| hw_add | 172 000 | 1025.241ms | 5.961μs | 3.777μs | 35.135ms | ░░░░░░░░░░ 0.5% |
| div_rem_unsigned | 2 000 | 589.634ms | 294.817μs | 242.611μs | 616.535μs | ░░░░░░░░░░ 0.3% |
| pow2 | 733 000 | 456.604ms | 0.623μs | 0.461μs | 75.320μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 318.807ms | 318.807μs | 285.851μs | 627.395μs | ░░░░░░░░░░ 0.1% |
| remu | 1 000 | 283.499ms | 283.499μs | 249.374μs | 574.487μs | ░░░░░░░░░░ 0.1% |
| compare_unsigned | 4 000 | 219.553ms | 54.888μs | 36.969μs | 218.505μs | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 000 | 203.410ms | 22.601μs | 15.298μs | 130.462μs | ░░░░░░░░░░ 0.1% |
| shr_s | 2 000 | 114.790ms | 57.395μs | 46.777μs | 137.736μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 104.475ms | 52.237μs | 33.152μs | 162.852μs | ░░░░░░░░░░ 0.0% |
| sub | 3 000 | 89.667ms | 29.889μs | 18.164μs | 110.245μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 89.199ms | 44.600μs | 19.276μs | 33.315ms | ░░░░░░░░░░ 0.0% |
| add | 47 004 | 83.725ms | 1.781μs | 0.751μs | 52.868μs | ░░░░░░░░░░ 0.0% |
| negate | 3 000 | 58.742ms | 19.581μs | 12.313μs | 66.543μs | ░░░░░░░░░░ 0.0% |
| copy_negated_sign_bit | 1 000 | 55.456ms | 55.456μs | 46.627μs | 115.093μs | ░░░░░░░░░░ 0.0% |
| sign_extend_8 | 1 000 | 40.741ms | 40.741μs | 35.065μs | 101.598μs | ░░░░░░░░░░ 0.0% |
| sign_extend_16 | 1 000 | 39.565ms | 39.565μs | 33.672μs | 100.748μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 33.825ms | 33.792μs | 21.891μs | 108.211μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 33.623ms | 33.623μs | 25.738μs | 84.568μs | ░░░░░░░░░░ 0.0% |
| not | 3 000 | 33.340ms | 11.113μs | 8.095μs | 47.648μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 21.161ms | 21.161μs | 17.041μs | 85.579μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 18.685ms | 18.685μs | 14.957μs | 104.404μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 7.622ms | 7.622μs | 5.650μs | 25.687μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — █▌░░░░░░░░ 14.8% · 33479.042ms · 419 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 16348.682ms | 2.044ms | 1.743ms | 37.218ms | ▊░░░░░░░░░ 7.2% |
| extract_mantissa_bits | 8 000 | 14268.842ms | 1.784ms | 1.523ms | 36.944ms | ▋░░░░░░░░░ 6.3% |
| int_bits_to_float | 8 000 | 1015.753ms | 126.969μs | 27.561μs | 35.336ms | ░░░░░░░░░░ 0.4% |
| float_mul | 199 000 | 707.949ms | 3.558μs | 2.625μs | 94.696μs | ░░░░░░░░░░ 0.3% |
| float_sub | 120 000 | 479.093ms | 3.992μs | 2.655μs | 158.414μs | ░░░░░░░░░░ 0.2% |
| float_round_to_int | 2 000 | 125.178ms | 62.589μs | 27.482μs | 183.150μs | ░░░░░░░░░░ 0.1% |
| float_div | 19 000 | 116.156ms | 6.113μs | 2.615μs | 79.448μs | ░░░░░░░░░░ 0.1% |
| bits_to_fraction | 8 000 | 100.612ms | 12.576μs | 2.514μs | 82.203μs | ░░░░░░░░░░ 0.0% |
| float_to_unsigned_int | 1 000 | 86.645ms | 86.645μs | 69.159μs | 198.859μs | ░░░░░░░░░░ 0.0% |
| float_add | 13 000 | 79.745ms | 6.134μs | 2.695μs | 92.322μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 8 000 | 40.141ms | 5.018μs | 0.961μs | 74.167μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 22.944ms | 2.868μs | 0.792μs | 70.772μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 20.493ms | 4.099μs | 2.295μs | 44.653μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 20.045ms | 6.682μs | 2.374μs | 45.194μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 17.754ms | 4.438μs | 1.833μs | 43.862μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 17.403ms | 4.351μs | 2.254μs | 64.981μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 11.610ms | 11.610μs | 8.666μs | 43.831μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 2422.621ms · 8 298 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 4 149 004 | 1254.106ms | 0.302μs | 0.220μs | 83.144μs | ░░░░░░░░░░ 0.6% |
| push | 4 149 004 | 1168.515ms | 0.282μs | 0.220μs | 77.514μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▊░░░░░░░ 28.1% · 63662.331ms · 228 016 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 32171.898ms | 423.287μs | 10.891μs | 39.883ms | █▍░░░░░░░░ 14.2% |
| run_predecoded | 76 005 | 30886.926ms | 406.380μs | 3.175μs | 39.821ms | █▍░░░░░░░░ 13.6% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.3% · 603.375ms · 76 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 76 005 | 603.375ms | 7.939μs | 3.868μs | 120.744μs | ░░░░░░░░░░ 0.3% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 131.655μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 131.655μs | 131.655μs | 131.655μs | 131.655μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▍░░░░░░░░ 14.3% · 32437.854ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 32437.854ms | 32437.854ms | 32437.854ms | 32437.854ms | █▍░░░░░░░░ 14.3% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.3% · 30069.471ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 4478.077ms | 4.478ms | 3.929ms | 39.426ms | ▎░░░░░░░░░ 2.0% |
| fsgnjn.s | 1 000 | 4318.900ms | 4.319ms | 3.867ms | 39.220ms | ▎░░░░░░░░░ 1.9% |
| fsgnjx.s | 1 000 | 4218.117ms | 4.218ms | 3.784ms | 39.805ms | ▏░░░░░░░░░ 1.9% |
| fclass.s | 1 000 | 2303.210ms | 2.303ms | 2.084ms | 8.237ms | ▏░░░░░░░░░ 1.0% |
| fmv.x.w | 1 000 | 2109.720ms | 2.110ms | 1.837ms | 35.230ms | ▏░░░░░░░░░ 0.9% |
| mulh | 1 000 | 1986.358ms | 1.986ms | 1.756ms | 32.913ms | ▏░░░░░░░░░ 0.9% |
| mulhsu | 1 000 | 1965.076ms | 1.965ms | 1.738ms | 5.982ms | ▏░░░░░░░░░ 0.9% |
| mul | 1 000 | 1948.225ms | 1.948ms | 1.743ms | 34.727ms | ▏░░░░░░░░░ 0.9% |
| mulhu | 1 000 | 1936.303ms | 1.936ms | 1.654ms | 7.418ms | ▏░░░░░░░░░ 0.9% |
| flw | 4 000 | 431.310ms | 107.827μs | 40.174μs | 408.329μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 335.510ms | 335.510μs | 299.136μs | 705.390μs | ░░░░░░░░░░ 0.1% |
| sb | 1 000 | 334.690ms | 334.690μs | 258.660μs | 726.820μs | ░░░░░░░░░░ 0.1% |
| remu | 1 000 | 299.531ms | 299.531μs | 261.726μs | 656.450μs | ░░░░░░░░░░ 0.1% |
| sh | 1 000 | 259.902ms | 259.902μs | 207.495μs | 620.442μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 172.583ms | 172.583μs | 98.193μs | 390.054μs | ░░░░░░░░░░ 0.1% |
| lb | 1 000 | 157.803ms | 157.803μs | 134.590μs | 351.062μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 153.195ms | 153.195μs | 133.097μs | 346.634μs | ░░░░░░░░░░ 0.1% |
| slli | 1 000 | 141.693ms | 141.693μs | 105.506μs | 737.961μs | ░░░░░░░░░░ 0.1% |
| lh | 1 000 | 136.711ms | 136.711μs | 117.779μs | 300.909μs | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 126.997ms | 126.997μs | 99.625μs | 272.646μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 125.426ms | 62.713μs | 23.013μs | 403.530μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 113.142ms | 113.142μs | 92.762μs | 253.851μs | ░░░░░░░░░░ 0.0% |
| fcvt.wu.s | 1 000 | 105.920ms | 105.920μs | 80.390μs | 275.011μs | ░░░░░░░░░░ 0.0% |
| lbu | 1 000 | 99.512ms | 99.512μs | 84.908μs | 227.763μs | ░░░░░░░░░░ 0.0% |
| sra | 1 000 | 99.331ms | 99.331μs | 85.338μs | 196.224μs | ░░░░░░░░░░ 0.0% |
| bltu | 1 000 | 98.516ms | 98.516μs | 78.747μs | 243.021μs | ░░░░░░░░░░ 0.0% |
| srli | 1 000 | 89.959ms | 89.959μs | 67.555μs | 209.940μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 86.438ms | 86.438μs | 72.955μs | 189.161μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 76.334ms | 76.334μs | 32.160μs | 323.641μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 75.111ms | 75.111μs | 32.721μs | 33.328ms | ░░░░░░░░░░ 0.0% |
| srai | 1 000 | 74.720ms | 74.720μs | 63.538μs | 167.742μs | ░░░░░░░░░░ 0.0% |
| sltu | 1 000 | 73.037ms | 73.037μs | 55.954μs | 163.844μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 71.939ms | 71.939μs | 22.672μs | 340.302μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 69.318ms | 69.318μs | 53.269μs | 193.629μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 68.286ms | 68.286μs | 23.684μs | 208.778μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 64.630ms | 64.630μs | 52.768μs | 245.466μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 62.837ms | 62.837μs | 51.125μs | 157.774μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 62.170ms | 62.170μs | 42.790μs | 192.898μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 60.605ms | 60.605μs | 38.792μs | 189.803μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 59.468ms | 59.409μs | 29.235μs | 158.795μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 48.831ms | 48.831μs | 21.080μs | 127.377μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 44.964ms | 44.964μs | 37.630μs | 137.636μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 42.713ms | 14.223μs | 3.016μs | 204.079μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 41.622ms | 41.622μs | 32.079μs | 136.604μs | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 41.176ms | 41.176μs | 30.637μs | 191.175μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 40.264ms | 40.264μs | 21.489μs | 124.311μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 39.023ms | 39.023μs | 22.832μs | 103.342μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 32.511ms | 32.511μs | 26.479μs | 90.408μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 26.859ms | 26.859μs | 19.827μs | 135.823μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 25.808ms | 25.808μs | 20.838μs | 82.564μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 23.948ms | 23.948μs | 12.062μs | 102.851μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 23.190ms | 23.190μs | 18.344μs | 81.672μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 22.465ms | 22.465μs | 17.963μs | 124.230μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 22.193ms | 22.193μs | 17.442μs | 178.632μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 17.804ms | 17.804μs | 12.954μs | 82.143μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 17.588ms | 17.588μs | 11.932μs | 76.502μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 17.540ms | 17.540μs | 13.465μs | 67.175μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 16.657ms | 16.657μs | 11.251μs | 87.232μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 16.599ms | 16.599μs | 11.982μs | 55.503μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 16.125ms | 16.125μs | 12.703μs | 90.989μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 14.410ms | 14.410μs | 10.841μs | 80.479μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 13.716ms | 13.716μs | 10.419μs | 53.770μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 12.852ms | 12.852μs | 9.988μs | 53.840μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ▏░░░░░░░░░ 0.8% · 1896.084ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| read_word_float | 4 000 | 411.095ms | 102.774μs | 38.441μs | 393.200μs | ░░░░░░░░░░ 0.2% |
| write_byte | 1 000 | 311.707ms | 311.707μs | 244.895μs | 666.288μs | ░░░░░░░░░░ 0.1% |
| write_half | 1 000 | 246.829ms | 246.829μs | 196.816μs | 569.798μs | ░░░░░░░░░░ 0.1% |
| read_byte | 2 000 | 188.109ms | 94.054μs | 75.170μs | 232.301μs | ░░░░░░░░░░ 0.1% |
| read_half | 2 000 | 155.509ms | 77.754μs | 63.408μs | 177.660μs | ░░░░░░░░░░ 0.1% |
| read_word | 2 000 | 42.100ms | 21.050μs | 10.971μs | 105.987μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 29.083ms | 29.083μs | 21.600μs | 116.406μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 16.688ms | 16.688μs | 10.509μs | 78.857μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.2% · 494.964ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| read_word_float | 4 000 | 361.972ms | 90.493μs | 30.496μs | 372.251μs | ░░░░░░░░░░ 0.2% |
| compute_addr | 12 000 | 78.791ms | 6.566μs | 2.905μs | 72.154μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 18.964ms | 1.580μs | 0.521μs | 46.767μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 14.207ms | 4.736μs | 1.502μs | 39.774μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 12.255ms | 3.064μs | 0.641μs | 12.733μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 5.133ms | 0.642μs | 0.160μs | 34.724μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 3.641ms | 3.641μs | 2.324μs | 11.582μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 74.199ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 74.199ms | 74.199ms | 74.199ms | 74.199ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 32.039ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 69 004 | 32.039ms | 0.464μs | 0.210μs | 39.814μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 32437.854ms | 32437.854ms | 32437.854ms | 32437.854ms |
| computer:reset | 1 | 75.920ms | 75.920ms | 75.920ms | 75.920ms |
| computer:screen/init_screen | 1 | 74.199ms | 74.199ms | 74.199ms | 74.199ms |
| computer:instruction/fsgnj.s | 1000 | 4478.077ms | 4.478ms | 3.929ms | 39.426ms |
| computer:instruction/fsgnjn.s | 1000 | 4318.900ms | 4.319ms | 3.867ms | 39.220ms |
| computer:instruction/fsgnjx.s | 1000 | 4218.117ms | 4.218ms | 3.784ms | 39.805ms |
| computer:instruction/fclass.s | 1000 | 2303.210ms | 2.303ms | 2.084ms | 8.237ms |
| computer:instruction/fmv.x.w | 1000 | 2109.720ms | 2.110ms | 1.837ms | 35.230ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 16348.682ms | 2.044ms | 1.743ms | 37.218ms |
| computer:instruction/mulh | 1000 | 1986.358ms | 1.986ms | 1.756ms | 32.913ms |
| computer:instruction/mulhsu | 1000 | 1965.076ms | 1.965ms | 1.738ms | 5.982ms |
| computer:instruction/mul | 1000 | 1948.225ms | 1.948ms | 1.743ms | 34.727ms |
| computer:instruction/mulhu | 1000 | 1936.303ms | 1.936ms | 1.654ms | 7.418ms |
| computer:alu/int/mul | 1000 | 1934.705ms | 1.935ms | 1.732ms | 34.715ms |
| computer:alu/int/mulh | 1000 | 1927.220ms | 1.927ms | 1.715ms | 32.870ms |
| computer:alu/int/mulhsu | 1000 | 1903.431ms | 1.903ms | 1.695ms | 5.883ms |
| computer:alu/int/mul_unsigned_64 | 4000 | 7583.324ms | 1.896ms | 1.635ms | 34.709ms |
| computer:alu/int/mulhu | 1000 | 1872.324ms | 1.872ms | 1.637ms | 7.362ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 14268.842ms | 1.784ms | 1.523ms | 36.944ms |
| computer:cycle/do_cycle | 76005 | 32171.898ms | 423.287μs | 10.891μs | 39.883ms |
| computer:cycle/run_predecoded | 76005 | 30886.926ms | 406.380μs | 3.175μs | 39.821ms |
| computer:instruction/divu | 1000 | 335.510ms | 335.510μs | 299.136μs | 705.390μs |
| computer:instruction/sb | 1000 | 334.690ms | 334.690μs | 258.660μs | 726.820μs |
| computer:alu/int/divu | 1000 | 318.807ms | 318.807μs | 285.851μs | 627.395μs |
| computer:memory/write_byte | 1000 | 311.707ms | 311.707μs | 244.895μs | 666.288μs |
| computer:instruction/remu | 1000 | 299.531ms | 299.531μs | 261.726μs | 656.450μs |
| computer:alu/int/div_rem_unsigned | 2000 | 589.634ms | 294.817μs | 242.611μs | 616.535μs |
| computer:alu/int/remu | 1000 | 283.499ms | 283.499μs | 249.374μs | 574.487μs |
| computer:instruction/sh | 1000 | 259.902ms | 259.902μs | 207.495μs | 620.442μs |
| computer:memory/write_half | 1000 | 246.829ms | 246.829μs | 196.816μs | 569.798μs |
| computer:instruction/fmv.w.x | 1000 | 172.583ms | 172.583μs | 98.193μs | 390.054μs |
| computer:instruction/lb | 1000 | 157.803ms | 157.803μs | 134.590μs | 351.062μs |
| computer:instruction/sll | 1000 | 153.195ms | 153.195μs | 133.097μs | 346.634μs |
| computer:instruction/slli | 1000 | 141.693ms | 141.693μs | 105.506μs | 737.961μs |
| computer:instruction/lh | 1000 | 136.711ms | 136.711μs | 117.779μs | 300.909μs |
| computer:cycle/stdout/init_ascii | 1 | 131.655μs | 131.655μs | 131.655μs | 131.655μs |
| computer:instruction/fcvt.w.s | 1000 | 126.997ms | 126.997μs | 99.625μs | 272.646μs |
| computer:alu/float/int_bits_to_float | 8000 | 1015.753ms | 126.969μs | 27.561μs | 35.336ms |
| computer:instruction/srl | 1000 | 113.142ms | 113.142μs | 92.762μs | 253.851μs |
| computer:instruction/flw | 4000 | 431.310ms | 107.827μs | 40.174μs | 408.329μs |
| computer:instruction/fcvt.wu.s | 1000 | 105.920ms | 105.920μs | 80.390μs | 275.011μs |
| computer:memory/read_word_float | 4000 | 411.095ms | 102.774μs | 38.441μs | 393.200μs |
| computer:instruction/lbu | 1000 | 99.512ms | 99.512μs | 84.908μs | 227.763μs |
| computer:alu/int/shl | 125000 | 12417.530ms | 99.340μs | 27.621μs | 34.826ms |
| computer:instruction/sra | 1000 | 99.331ms | 99.331μs | 85.338μs | 196.224μs |
| computer:instruction/bltu | 1000 | 98.516ms | 98.516μs | 78.747μs | 243.021μs |
| computer:memory/read_byte | 2000 | 188.109ms | 94.054μs | 75.170μs | 232.301μs |
| computer:memory/__internal/read_word_float | 4000 | 361.972ms | 90.493μs | 30.496μs | 372.251μs |
| computer:instruction/srli | 1000 | 89.959ms | 89.959μs | 67.555μs | 209.940μs |
| computer:tick | 80 | 7.026ms | 87.825μs | 78.045μs | 130.552μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 86.645ms | 86.645μs | 69.159μs | 198.859μs |
| computer:instruction/lhu | 1000 | 86.438ms | 86.438μs | 72.955μs | 189.161μs |
| computer:memory/read_half | 2000 | 155.509ms | 77.754μs | 63.408μs | 177.660μs |
| computer:instruction/fmin.s | 1000 | 76.334ms | 76.334μs | 32.160μs | 323.641μs |
| computer:instruction/andi | 1000 | 75.111ms | 75.111μs | 32.721μs | 33.328ms |
| computer:instruction/srai | 1000 | 74.720ms | 74.720μs | 63.538μs | 167.742μs |
| computer:instruction/sltu | 1000 | 73.037ms | 73.037μs | 55.954μs | 163.844μs |
| computer:instruction/div | 1000 | 71.939ms | 71.939μs | 22.672μs | 340.302μs |
| computer:instruction/xori | 1000 | 69.318ms | 69.318μs | 53.269μs | 193.629μs |
| computer:instruction/fcvt.s.w | 1000 | 68.286ms | 68.286μs | 23.684μs | 208.778μs |
| computer:instruction/sltiu | 1000 | 64.630ms | 64.630μs | 52.768μs | 245.466μs |
| computer:instruction/bgeu | 1000 | 62.837ms | 62.837μs | 51.125μs | 157.774μs |
| computer:instruction/lw | 2000 | 125.426ms | 62.713μs | 23.013μs | 403.530μs |
| computer:alu/float/float_round_to_int | 2000 | 125.178ms | 62.589μs | 27.482μs | 183.150μs |
| computer:instruction/xor | 1000 | 62.170ms | 62.170μs | 42.790μs | 192.898μs |
| computer:instruction/rem | 1000 | 60.605ms | 60.605μs | 38.792μs | 189.803μs |
| computer:instruction/jalr | 1001 | 59.468ms | 59.409μs | 29.235μs | 158.795μs |
| computer:alu/int/shr_s | 2000 | 114.790ms | 57.395μs | 46.777μs | 137.736μs |
| computer:alu/int/copy_negated_sign_bit | 1000 | 55.456ms | 55.456μs | 46.627μs | 115.093μs |
| computer:alu/int/compare_unsigned | 4000 | 219.553ms | 54.888μs | 36.969μs | 218.505μs |
| computer:alu/int/xor | 2000 | 104.475ms | 52.237μs | 33.152μs | 162.852μs |
| computer:alu/int/shr_u | 34000 | 1719.912ms | 50.586μs | 28.032μs | 30.932ms |
| computer:instruction/or | 1000 | 48.831ms | 48.831μs | 21.080μs | 127.377μs |
| computer:instruction/sub | 1000 | 44.964ms | 44.964μs | 37.630μs | 137.636μs |
| computer:alu/int/and | 2000 | 89.199ms | 44.600μs | 19.276μs | 33.315ms |
| computer:instruction/sw | 1000 | 41.622ms | 41.622μs | 32.079μs | 136.604μs |
| computer:instruction/and | 1000 | 41.176ms | 41.176μs | 30.637μs | 191.175μs |
| computer:alu/int/sign_extend_8 | 1000 | 40.741ms | 40.741μs | 35.065μs | 101.598μs |
| computer:instruction/ori | 1000 | 40.264ms | 40.264μs | 21.489μs | 124.311μs |
| computer:alu/int/sign_extend_16 | 1000 | 39.565ms | 39.565μs | 33.672μs | 100.748μs |
| computer:instruction/fsw | 1000 | 39.023ms | 39.023μs | 22.832μs | 103.342μs |
| computer:alu/int/mul_unsigned_64_step | 64000 | 2174.852ms | 33.982μs | 26.750μs | 5.273ms |
| computer:alu/int/clear_bit0 | 1001 | 33.825ms | 33.792μs | 21.891μs | 108.211μs |
| computer:alu/int/rem | 1000 | 33.623ms | 33.623μs | 25.738μs | 84.568μs |
| computer:instruction/fnmsub | 1000 | 32.511ms | 32.511μs | 26.479μs | 90.408μs |
| computer:alu/int/sub | 3000 | 89.667ms | 29.889μs | 18.164μs | 110.245μs |
| computer:memory/write_word | 1000 | 29.083ms | 29.083μs | 21.600μs | 116.406μs |
| computer:alu/int/mask_low_bits | 209000 | 5694.808ms | 27.248μs | 22.271μs | 32.590ms |
| computer:instruction/fcvt.s.wu | 1000 | 26.859ms | 26.859μs | 19.827μs | 135.823μs |
| computer:instruction/fnmadd | 1000 | 25.808ms | 25.808μs | 20.838μs | 82.564μs |
| computer:instruction/feq.s | 1000 | 23.948ms | 23.948μs | 12.062μs | 102.851μs |
| computer:instruction/fsub.s | 1000 | 23.190ms | 23.190μs | 18.344μs | 81.672μs |
| computer:alu/int/flip_sign_bit | 9000 | 203.410ms | 22.601μs | 15.298μs | 130.462μs |
| computer:instruction/fmadd | 1000 | 22.465ms | 22.465μs | 17.963μs | 124.230μs |
| computer:instruction/fmsub | 1000 | 22.193ms | 22.193μs | 17.442μs | 178.632μs |
| computer:alu/int/xor_sign_bit | 1000 | 21.161ms | 21.161μs | 17.041μs | 85.579μs |
| computer:memory/read_word | 2000 | 42.100ms | 21.050μs | 10.971μs | 105.987μs |
| computer:alu/int/negate | 3000 | 58.742ms | 19.581μs | 12.313μs | 66.543μs |
| computer:alu/int/copy_sign_bit | 1000 | 18.685ms | 18.685μs | 14.957μs | 104.404μs |
| computer:alu/int/mod_pow2 | 455000 | 8381.446ms | 18.421μs | 15.148μs | 34.688ms |
| computer:instruction/fdiv.s | 1000 | 17.804ms | 17.804μs | 12.954μs | 82.143μs |
| computer:instruction/slt | 1000 | 17.588ms | 17.588μs | 11.932μs | 76.502μs |
| computer:instruction/fmul.s | 1000 | 17.540ms | 17.540μs | 13.465μs | 67.175μs |
| computer:memory/write_word_float | 1000 | 16.688ms | 16.688μs | 10.509μs | 78.857μs |
| computer:instruction/fmax.s | 1000 | 16.657ms | 16.657μs | 11.251μs | 87.232μs |
| computer:instruction/add | 1000 | 16.599ms | 16.599μs | 11.982μs | 55.503μs |
| computer:instruction/fadd.s | 1000 | 16.125ms | 16.125μs | 12.703μs | 90.989μs |
| computer:instruction/slti | 1000 | 14.410ms | 14.410μs | 10.841μs | 80.479μs |
| computer:instruction/addi | 3003 | 42.713ms | 14.223μs | 3.016μs | 204.079μs |
| computer:alu/int/bitwise_op | 103000 | 1464.127ms | 14.215μs | 8.196μs | 33.313ms |
| computer:alu/int/or | 99000 | 1371.723ms | 13.856μs | 8.947μs | 5.057ms |
| computer:instruction/flt.s | 1000 | 13.716ms | 13.716μs | 10.419μs | 53.770μs |
| computer:instruction/fle.s | 1000 | 12.852ms | 12.852μs | 9.988μs | 53.840μs |
| computer:alu/float/bits_to_fraction | 8000 | 100.612ms | 12.576μs | 2.514μs | 82.203μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 11.610ms | 11.610μs | 8.666μs | 43.831μs |
| computer:alu/int/not | 3000 | 33.340ms | 11.113μs | 8.095μs | 47.648μs |
| computer:cycle/input/write_keys_to_memory | 76005 | 603.375ms | 7.939μs | 3.868μs | 120.744μs |
| computer:alu/int/div | 1000 | 7.622ms | 7.622μs | 5.650μs | 25.687μs |
| computer:alu/float/float_neg | 3000 | 20.045ms | 6.682μs | 2.374μs | 45.194μs |
| computer:memory/__internal/compute_addr | 12000 | 78.791ms | 6.566μs | 2.905μs | 72.154μs |
| computer:alu/float/float_add | 13000 | 79.745ms | 6.134μs | 2.695μs | 92.322μs |
| computer:alu/float/float_div | 19000 | 116.156ms | 6.113μs | 2.615μs | 79.448μs |
| computer:alu/int/hw_add | 172000 | 1025.241ms | 5.961μs | 3.777μs | 35.135ms |
| computer:alu/int/hw_sub | 865000 | 4363.616ms | 5.045μs | 3.737μs | 31.357ms |
| computer:alu/float/int_bits_to_float_apply_sign | 8000 | 40.141ms | 5.018μs | 0.961μs | 74.167μs |
| computer:memory/__internal/write_word | 3000 | 14.207ms | 4.736μs | 1.502μs | 39.774μs |
| computer:alu/float/int_to_float | 4000 | 17.754ms | 4.438μs | 1.833μs | 43.862μs |
| computer:alu/float/float_floor | 4000 | 17.403ms | 4.351μs | 2.254μs | 64.981μs |
| computer:alu/float/float_to_int_trunc | 5000 | 20.493ms | 4.099μs | 2.295μs | 44.653μs |
| computer:alu/float/float_sub | 120000 | 479.093ms | 3.992μs | 2.655μs | 158.414μs |
| computer:alu/int/low31 | 366001 | 1333.921ms | 3.645μs | 2.945μs | 29.323ms |
| computer:memory/__internal/write_word_float | 1000 | 3.641ms | 3.641μs | 2.324μs | 11.582μs |
| computer:alu/float/float_mul | 199000 | 707.949ms | 3.558μs | 2.625μs | 94.696μs |
| computer:alu/int/hw_mul | 708001 | 2259.759ms | 3.192μs | 2.144μs | 123.420μs |
| computer:memory/__internal/check_code_write | 4000 | 12.255ms | 3.064μs | 0.641μs | 12.733μs |
| computer:alu/int/hw_div | 677001 | 1971.693ms | 2.912μs | 2.344μs | 32.400ms |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 22.944ms | 2.868μs | 0.792μs | 70.772μs |
| computer:alu/int/add | 47004 | 83.725ms | 1.781μs | 0.751μs | 52.868μs |
| computer:memory/__internal/read_word | 12000 | 18.964ms | 1.580μs | 0.521μs | 46.767μs |
| computer:memory/__internal/maybe_materialize | 8000 | 5.133ms | 0.642μs | 0.160μs | 34.724μs |
| computer:alu/int/pow2 | 733000 | 456.604ms | 0.623μs | 0.461μs | 75.320μs |
| computer:debug/print_log | 69004 | 32.039ms | 0.464μs | 0.210μs | 39.814μs |
| computer:alu/stack/pop | 4149004 | 1254.106ms | 0.302μs | 0.220μs | 83.144μs |
| computer:alu/stack/push | 4149004 | 1168.515ms | 0.282μs | 0.220μs | 77.514μs |
