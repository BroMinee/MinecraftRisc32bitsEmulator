# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 143608.139ms · 9 681 177 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| reset | 1 | 37.736ms | 37.736ms | 37.736ms | 37.736ms | ░░░░░░░░░░ 0.0% |
| tick | 66 | 24.751ms | 375.017μs | 228.145μs | 596.521μs | ░░░░░░░░░░ 0.0% |
| look_hit | 66 | 7.315ms | 110.839μs | 52.437μs | 196.636μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▎░░░░░ 42.8% · 61465.791ms · 9 257 016 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — ██▏░░░░░░░ 21.0% · 30127.785ms · 3 137 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 101 000 | 9272.700ms | 91.809μs | 27.562μs | 20.386ms | ▋░░░░░░░░░ 6.5% |
| mod_pow2 | 327 000 | 5668.535ms | 17.335μs | 14.898μs | 20.267ms | ▍░░░░░░░░░ 3.9% |
| mask_low_bits | 129 000 | 3309.866ms | 25.658μs | 22.091μs | 20.275ms | ▎░░░░░░░░░ 2.3% |
| hw_sub | 644 000 | 3165.410ms | 4.915μs | 3.717μs | 11.439ms | ▎░░░░░░░░░ 2.2% |
| hw_mul | 428 001 | 1381.504ms | 3.228μs | 2.144μs | 19.668ms | ▏░░░░░░░░░ 1.0% |
| hw_div | 437 001 | 1203.843ms | 2.755μs | 2.305μs | 20.225ms | ▏░░░░░░░░░ 0.8% |
| bitwise_op | 103 000 | 1121.044ms | 10.884μs | 8.025μs | 11.631ms | ▏░░░░░░░░░ 0.8% |
| or | 99 000 | 1077.481ms | 10.884μs | 8.836μs | 11.632ms | ▏░░░░░░░░░ 0.8% |
| low31 | 238 001 | 819.976ms | 3.445μs | 2.935μs | 624.423μs | ░░░░░░░░░░ 0.6% |
| div_rem_unsigned | 2 000 | 560.994ms | 280.497μs | 237.423μs | 2.982ms | ░░░░░░░░░░ 0.4% |
| shr_u | 10 000 | 455.031ms | 45.503μs | 27.341μs | 159.597μs | ░░░░░░░░░░ 0.3% |
| pow2 | 533 000 | 320.440ms | 0.601μs | 0.450μs | 9.891ms | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 303.769ms | 303.769μs | 273.409μs | 2.986ms | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 267.537ms | 267.537μs | 243.303μs | 508.086μs | ░░░░░░░░░░ 0.2% |
| compare_unsigned | 4 000 | 194.651ms | 48.663μs | 36.198μs | 157.132μs | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 000 | 185.547ms | 20.616μs | 15.138μs | 94.867μs | ░░░░░░░░░░ 0.1% |
| hw_add | 25 000 | 161.341ms | 6.454μs | 4.158μs | 43.942μs | ░░░░░░░░░░ 0.1% |
| shr_s | 2 000 | 104.743ms | 52.372μs | 38.442μs | 119.323μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 89.519ms | 44.760μs | 22.101μs | 96.750μs | ░░░░░░░░░░ 0.1% |
| sub | 3 000 | 77.234ms | 25.745μs | 15.900μs | 62.607μs | ░░░░░░░░░░ 0.1% |
| negate | 3 000 | 51.290ms | 17.097μs | 11.151μs | 37.580μs | ░░░░░░░░░░ 0.0% |
| copy_negated_sign_bit | 1 000 | 49.885ms | 49.885μs | 41.277μs | 114.082μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 45.541ms | 22.771μs | 10.630μs | 56.495μs | ░░░░░░░░░░ 0.0% |
| sign_extend_8 | 1 000 | 37.754ms | 37.754μs | 32.871μs | 77.535μs | ░░░░░░░░░░ 0.0% |
| sign_extend_16 | 1 000 | 37.250ms | 37.250μs | 33.031μs | 88.265μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 30.911ms | 30.880μs | 16.050μs | 68.608μs | ░░░░░░░░░░ 0.0% |
| add | 23 004 | 30.425ms | 1.323μs | 0.761μs | 29.696μs | ░░░░░░░░░░ 0.0% |
| not | 3 000 | 30.350ms | 10.117μs | 7.294μs | 22.522μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 27.924ms | 27.924μs | 23.614μs | 73.316μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 20.059ms | 20.059μs | 16.000μs | 55.794μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 17.963ms | 17.963μs | 15.018μs | 37.029μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 7.268ms | 7.268μs | 5.861μs | 43.030μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — ██▏░░░░░░░ 20.7% · 29725.489ms · 400 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 14626.131ms | 1.828ms | 1.648ms | 23.012ms | █░░░░░░░░░ 10.2% |
| extract_mantissa_bits | 8 000 | 13012.204ms | 1.627ms | 1.484ms | 22.700ms | ▉░░░░░░░░░ 9.1% |
| float_mul | 197 000 | 658.969ms | 3.345μs | 2.575μs | 70.421μs | ░░░░░░░░░░ 0.5% |
| int_bits_to_float | 4 000 | 506.056ms | 126.514μs | 72.735μs | 10.319ms | ░░░░░░░░░░ 0.4% |
| float_sub | 120 000 | 454.222ms | 3.785μs | 2.655μs | 46.607μs | ░░░░░░░░░░ 0.3% |
| float_round_to_int | 2 000 | 108.788ms | 54.394μs | 25.788μs | 224.077μs | ░░░░░░░░░░ 0.1% |
| float_to_unsigned_int | 1 000 | 77.077ms | 77.077μs | 63.398μs | 204.872μs | ░░░░░░░░░░ 0.1% |
| float_div | 18 000 | 72.327ms | 4.018μs | 2.605μs | 39.744μs | ░░░░░░░░░░ 0.1% |
| bits_to_fraction | 4 000 | 49.201ms | 12.300μs | 5.150μs | 43.240μs | ░░░░░░░░░░ 0.0% |
| float_add | 9 000 | 45.145ms | 5.016μs | 2.765μs | 44.373μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 4 000 | 24.741ms | 6.185μs | 1.423μs | 71.623μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 19.319ms | 3.864μs | 2.284μs | 62.487μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 19.125ms | 6.375μs | 2.344μs | 65.653μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 16.743ms | 4.186μs | 2.254μs | 29.155μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 14.915ms | 3.729μs | 1.853μs | 34.865μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 10.597ms | 1.325μs | 0.551μs | 49.793μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 9.928ms | 9.928μs | 7.764μs | 21.851μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 1612.518ms · 5 720 008 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 2 860 004 | 855.147ms | 0.299μs | 0.221μs | 57.107μs | ░░░░░░░░░░ 0.6% |
| push | 2 860 004 | 757.371ms | 0.265μs | 0.210μs | 68.107μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▉░░░░░░░ 28.5% · 40977.176ms · 228 016 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 20691.467ms | 272.238μs | 10.810μs | 25.841ms | █▌░░░░░░░░ 14.4% |
| run_predecoded | 76 005 | 19874.720ms | 261.492μs | 3.196μs | 25.751ms | █▍░░░░░░░░ 13.8% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.3% · 410.914ms · 76 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 76 005 | 410.914ms | 5.406μs | 3.867μs | 7.797ms | ░░░░░░░░░░ 0.3% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 75.922μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 75.922μs | 75.922μs | 75.922μs | 75.922μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▌░░░░░░░░ 14.5% · 20845.030ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 20845.030ms | 20845.030ms | 20845.030ms | 20845.030ms | █▌░░░░░░░░ 14.5% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.4% · 19175.587ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 3872.374ms | 3.872ms | 3.584ms | 16.638ms | ▎░░░░░░░░░ 2.7% |
| fsgnjn.s | 1 000 | 3847.269ms | 3.847ms | 3.549ms | 24.062ms | ▎░░░░░░░░░ 2.7% |
| fsgnjx.s | 1 000 | 3831.441ms | 3.831ms | 3.524ms | 25.734ms | ▎░░░░░░░░░ 2.7% |
| fclass.s | 1 000 | 2072.407ms | 2.072ms | 1.924ms | 13.906ms | ▏░░░░░░░░░ 1.4% |
| fmv.x.w | 1 000 | 1831.465ms | 1.831ms | 1.701ms | 3.491ms | ▏░░░░░░░░░ 1.3% |
| divu | 1 000 | 316.383ms | 316.383μs | 284.951μs | 3.000ms | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 280.486ms | 280.486μs | 254.965μs | 539.996μs | ░░░░░░░░░░ 0.2% |
| sb | 1 000 | 268.535ms | 268.535μs | 240.668μs | 555.996μs | ░░░░░░░░░░ 0.2% |
| sh | 1 000 | 210.108ms | 210.108μs | 184.724μs | 429.540μs | ░░░░░░░░░░ 0.1% |
| lb | 1 000 | 139.812ms | 139.812μs | 125.072μs | 265.044μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 134.026ms | 134.026μs | 121.035μs | 267.408μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 131.170ms | 131.170μs | 82.834μs | 10.330ms | ░░░░░░░░░░ 0.1% |
| lh | 1 000 | 123.345ms | 123.345μs | 110.797μs | 237.733μs | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 112.652ms | 112.652μs | 92.272μs | 377.453μs | ░░░░░░░░░░ 0.1% |
| slli | 1 000 | 109.566ms | 109.566μs | 98.182μs | 287.876μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 94.028ms | 94.028μs | 78.146μs | 188.141μs | ░░░░░░░░░░ 0.1% |
| lbu | 1 000 | 92.872ms | 92.872μs | 83.064μs | 182.440μs | ░░░░░░░░░░ 0.1% |
| fcvt.wu.s | 1 000 | 92.387ms | 92.387μs | 75.020μs | 266.998μs | ░░░░░░░░░░ 0.1% |
| sra | 1 000 | 87.887ms | 87.887μs | 75.981μs | 185.235μs | ░░░░░░░░░░ 0.1% |
| bltu | 1 000 | 81.574ms | 81.574μs | 68.478μs | 184.774μs | ░░░░░░░░░░ 0.1% |
| lhu | 1 000 | 78.058ms | 78.058μs | 69.880μs | 197.247μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 73.320ms | 36.660μs | 18.164μs | 171.619μs | ░░░░░░░░░░ 0.1% |
| srli | 1 000 | 71.955ms | 71.955μs | 58.919μs | 151.913μs | ░░░░░░░░░░ 0.1% |
| flw | 4 000 | 71.715ms | 17.929μs | 10.169μs | 83.415μs | ░░░░░░░░░░ 0.0% |
| srai | 1 000 | 71.137ms | 71.137μs | 61.906μs | 133.519μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 64.390ms | 64.390μs | 52.558μs | 126.726μs | ░░░░░░░░░░ 0.0% |
| sltu | 1 000 | 60.765ms | 60.765μs | 51.876μs | 119.362μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 59.007ms | 59.007μs | 51.055μs | 190.795μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 55.792ms | 55.792μs | 48.581μs | 135.021μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 52.711ms | 52.658μs | 20.528μs | 109.854μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 49.241ms | 49.241μs | 33.332μs | 116.877μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 46.736ms | 46.736μs | 23.434μs | 296.783μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 42.938ms | 42.938μs | 35.767μs | 200.624μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 42.597ms | 42.597μs | 36.207μs | 88.145μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 37.828ms | 37.828μs | 24.897μs | 79.989μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 34.877ms | 34.877μs | 28.283μs | 101.168μs | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 32.656ms | 32.656μs | 24.295μs | 76.292μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 32.625ms | 32.625μs | 19.837μs | 128.490μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 30.846ms | 10.272μs | 2.675μs | 180.606μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 30.731ms | 30.731μs | 26.229μs | 76.452μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 24.208ms | 24.208μs | 20.027μs | 84.176μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 24.020ms | 24.020μs | 20.097μs | 84.126μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 23.697ms | 23.697μs | 19.486μs | 57.347μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 23.517ms | 23.517μs | 19.957μs | 67.195μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 22.318ms | 22.318μs | 18.234μs | 64.179μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 20.917ms | 20.917μs | 17.252μs | 61.645μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 20.573ms | 20.573μs | 14.718μs | 66.764μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 20.066ms | 20.066μs | 16.611μs | 60.944μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 19.395ms | 19.395μs | 14.617μs | 55.994μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 19.017ms | 19.017μs | 15.929μs | 54.060μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 18.908ms | 18.908μs | 14.066μs | 68.758μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 17.758ms | 17.758μs | 13.254μs | 43.321μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 16.696ms | 16.696μs | 12.213μs | 110.145μs | ░░░░░░░░░░ 0.0% |
| mulh | 1 000 | 14.925ms | 14.925μs | 11.792μs | 49.813μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 14.542ms | 14.542μs | 10.880μs | 82.063μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 14.349ms | 14.349μs | 11.161μs | 45.575μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 14.137ms | 14.137μs | 11.371μs | 53.289μs | ░░░░░░░░░░ 0.0% |
| mulhu | 1 000 | 14.084ms | 14.084μs | 11.601μs | 45.215μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 13.012ms | 13.012μs | 10.690μs | 44.593μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 12.926ms | 12.926μs | 10.299μs | 48.550μs | ░░░░░░░░░░ 0.0% |
| mulhsu | 1 000 | 12.729ms | 12.729μs | 10.329μs | 109.483μs | ░░░░░░░░░░ 0.0% |
| mul | 1 000 | 12.108ms | 12.108μs | 9.718μs | 28.363μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 11.974ms | 11.974μs | 9.989μs | 26.900μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ▏░░░░░░░░░ 0.7% · 1014.772ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_byte | 1 000 | 255.015ms | 255.015μs | 228.786μs | 529.096μs | ░░░░░░░░░░ 0.2% |
| write_half | 1 000 | 198.241ms | 198.241μs | 173.543μs | 408.481μs | ░░░░░░░░░░ 0.1% |
| read_byte | 2 000 | 170.249ms | 85.124μs | 73.707μs | 171.019μs | ░░░░░░░░░░ 0.1% |
| read_half | 2 000 | 141.142ms | 70.571μs | 60.813μs | 146.373μs | ░░░░░░░░░░ 0.1% |
| read_word_float | 4 000 | 55.955ms | 13.989μs | 8.867μs | 73.226μs | ░░░░░░░░░░ 0.0% |
| read_word | 2 000 | 35.300ms | 17.650μs | 8.837μs | 50.734μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 23.463ms | 23.463μs | 18.605μs | 90.759μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 11.087ms | 11.087μs | 8.626μs | 43.992μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 124.320ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| compute_addr | 12 000 | 64.964ms | 5.414μs | 2.855μs | 37.129μs | ░░░░░░░░░░ 0.0% |
| read_word_float | 4 000 | 16.995ms | 4.249μs | 1.552μs | 11.211μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 15.415ms | 1.285μs | 0.521μs | 6.101μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 11.357ms | 3.786μs | 1.222μs | 11.691μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 7.835ms | 1.959μs | 0.672μs | 7.423μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 5.108ms | 0.639μs | 0.170μs | 4.428μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 2.646ms | 2.646μs | 1.673μs | 6.773μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 39.147ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 36.833ms | 36.833ms | 36.833ms | 36.833ms | ░░░░░░░░░░ 0.0% |
| build_frame | 1 | 1.282ms | 1.282ms | 1.282ms | 1.282ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.032ms | 1.032ms | 1.032ms | 1.032ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 20.832ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 69 004 | 20.832ms | 0.302μs | 0.210μs | 7.113μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 20845.030ms | 20845.030ms | 20845.030ms | 20845.030ms |
| computer:reset | 1 | 37.736ms | 37.736ms | 37.736ms | 37.736ms |
| computer:screen/init_screen | 1 | 36.833ms | 36.833ms | 36.833ms | 36.833ms |
| computer:instruction/fsgnj.s | 1000 | 3872.374ms | 3.872ms | 3.584ms | 16.638ms |
| computer:instruction/fsgnjn.s | 1000 | 3847.269ms | 3.847ms | 3.549ms | 24.062ms |
| computer:instruction/fsgnjx.s | 1000 | 3831.441ms | 3.831ms | 3.524ms | 25.734ms |
| computer:instruction/fclass.s | 1000 | 2072.407ms | 2.072ms | 1.924ms | 13.906ms |
| computer:instruction/fmv.x.w | 1000 | 1831.465ms | 1.831ms | 1.701ms | 3.491ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 14626.131ms | 1.828ms | 1.648ms | 23.012ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 13012.204ms | 1.627ms | 1.484ms | 22.700ms |
| computer:screen/build_frame | 1 | 1.282ms | 1.282ms | 1.282ms | 1.282ms |
| computer:screen/build_floor | 1 | 1.032ms | 1.032ms | 1.032ms | 1.032ms |
| computer:tick | 66 | 24.751ms | 375.017μs | 228.145μs | 596.521μs |
| computer:instruction/divu | 1000 | 316.383ms | 316.383μs | 284.951μs | 3.000ms |
| computer:alu/int/divu | 1000 | 303.769ms | 303.769μs | 273.409μs | 2.986ms |
| computer:alu/int/div_rem_unsigned | 2000 | 560.994ms | 280.497μs | 237.423μs | 2.982ms |
| computer:instruction/remu | 1000 | 280.486ms | 280.486μs | 254.965μs | 539.996μs |
| computer:cycle/do_cycle | 76005 | 20691.467ms | 272.238μs | 10.810μs | 25.841ms |
| computer:instruction/sb | 1000 | 268.535ms | 268.535μs | 240.668μs | 555.996μs |
| computer:alu/int/remu | 1000 | 267.537ms | 267.537μs | 243.303μs | 508.086μs |
| computer:cycle/run_predecoded | 76005 | 19874.720ms | 261.492μs | 3.196μs | 25.751ms |
| computer:memory/write_byte | 1000 | 255.015ms | 255.015μs | 228.786μs | 529.096μs |
| computer:instruction/sh | 1000 | 210.108ms | 210.108μs | 184.724μs | 429.540μs |
| computer:memory/write_half | 1000 | 198.241ms | 198.241μs | 173.543μs | 408.481μs |
| computer:instruction/lb | 1000 | 139.812ms | 139.812μs | 125.072μs | 265.044μs |
| computer:instruction/sll | 1000 | 134.026ms | 134.026μs | 121.035μs | 267.408μs |
| computer:instruction/fmv.w.x | 1000 | 131.170ms | 131.170μs | 82.834μs | 10.330ms |
| computer:alu/float/int_bits_to_float | 4000 | 506.056ms | 126.514μs | 72.735μs | 10.319ms |
| computer:instruction/lh | 1000 | 123.345ms | 123.345μs | 110.797μs | 237.733μs |
| computer:instruction/fcvt.w.s | 1000 | 112.652ms | 112.652μs | 92.272μs | 377.453μs |
| computer:look_hit | 66 | 7.315ms | 110.839μs | 52.437μs | 196.636μs |
| computer:instruction/slli | 1000 | 109.566ms | 109.566μs | 98.182μs | 287.876μs |
| computer:instruction/srl | 1000 | 94.028ms | 94.028μs | 78.146μs | 188.141μs |
| computer:instruction/lbu | 1000 | 92.872ms | 92.872μs | 83.064μs | 182.440μs |
| computer:instruction/fcvt.wu.s | 1000 | 92.387ms | 92.387μs | 75.020μs | 266.998μs |
| computer:alu/int/shl | 101000 | 9272.700ms | 91.809μs | 27.562μs | 20.386ms |
| computer:instruction/sra | 1000 | 87.887ms | 87.887μs | 75.981μs | 185.235μs |
| computer:memory/read_byte | 2000 | 170.249ms | 85.124μs | 73.707μs | 171.019μs |
| computer:instruction/bltu | 1000 | 81.574ms | 81.574μs | 68.478μs | 184.774μs |
| computer:instruction/lhu | 1000 | 78.058ms | 78.058μs | 69.880μs | 197.247μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 77.077ms | 77.077μs | 63.398μs | 204.872μs |
| computer:cycle/stdout/init_ascii | 1 | 75.922μs | 75.922μs | 75.922μs | 75.922μs |
| computer:instruction/srli | 1000 | 71.955ms | 71.955μs | 58.919μs | 151.913μs |
| computer:instruction/srai | 1000 | 71.137ms | 71.137μs | 61.906μs | 133.519μs |
| computer:memory/read_half | 2000 | 141.142ms | 70.571μs | 60.813μs | 146.373μs |
| computer:instruction/xori | 1000 | 64.390ms | 64.390μs | 52.558μs | 126.726μs |
| computer:instruction/sltu | 1000 | 60.765ms | 60.765μs | 51.876μs | 119.362μs |
| computer:instruction/sltiu | 1000 | 59.007ms | 59.007μs | 51.055μs | 190.795μs |
| computer:instruction/bgeu | 1000 | 55.792ms | 55.792μs | 48.581μs | 135.021μs |
| computer:alu/float/float_round_to_int | 2000 | 108.788ms | 54.394μs | 25.788μs | 224.077μs |
| computer:instruction/jalr | 1001 | 52.711ms | 52.658μs | 20.528μs | 109.854μs |
| computer:alu/int/shr_s | 2000 | 104.743ms | 52.372μs | 38.442μs | 119.323μs |
| computer:alu/int/copy_negated_sign_bit | 1000 | 49.885ms | 49.885μs | 41.277μs | 114.082μs |
| computer:instruction/xor | 1000 | 49.241ms | 49.241μs | 33.332μs | 116.877μs |
| computer:alu/int/compare_unsigned | 4000 | 194.651ms | 48.663μs | 36.198μs | 157.132μs |
| computer:instruction/fmin.s | 1000 | 46.736ms | 46.736μs | 23.434μs | 296.783μs |
| computer:alu/int/shr_u | 10000 | 455.031ms | 45.503μs | 27.341μs | 159.597μs |
| computer:alu/int/xor | 2000 | 89.519ms | 44.760μs | 22.101μs | 96.750μs |
| computer:instruction/rem | 1000 | 42.938ms | 42.938μs | 35.767μs | 200.624μs |
| computer:instruction/sub | 1000 | 42.597ms | 42.597μs | 36.207μs | 88.145μs |
| computer:instruction/andi | 1000 | 37.828ms | 37.828μs | 24.897μs | 79.989μs |
| computer:alu/int/sign_extend_8 | 1000 | 37.754ms | 37.754μs | 32.871μs | 77.535μs |
| computer:alu/int/sign_extend_16 | 1000 | 37.250ms | 37.250μs | 33.031μs | 88.265μs |
| computer:instruction/lw | 2000 | 73.320ms | 36.660μs | 18.164μs | 171.619μs |
| computer:instruction/sw | 1000 | 34.877ms | 34.877μs | 28.283μs | 101.168μs |
| computer:instruction/and | 1000 | 32.656ms | 32.656μs | 24.295μs | 76.292μs |
| computer:instruction/fcvt.s.w | 1000 | 32.625ms | 32.625μs | 19.837μs | 128.490μs |
| computer:alu/int/clear_bit0 | 1001 | 30.911ms | 30.880μs | 16.050μs | 68.608μs |
| computer:instruction/fnmsub | 1000 | 30.731ms | 30.731μs | 26.229μs | 76.452μs |
| computer:alu/int/rem | 1000 | 27.924ms | 27.924μs | 23.614μs | 73.316μs |
| computer:alu/int/sub | 3000 | 77.234ms | 25.745μs | 15.900μs | 62.607μs |
| computer:alu/int/mask_low_bits | 129000 | 3309.866ms | 25.658μs | 22.091μs | 20.275ms |
| computer:instruction/or | 1000 | 24.208ms | 24.208μs | 20.027μs | 84.176μs |
| computer:instruction/fnmadd | 1000 | 24.020ms | 24.020μs | 20.097μs | 84.126μs |
| computer:instruction/fsw | 1000 | 23.697ms | 23.697μs | 19.486μs | 57.347μs |
| computer:instruction/ori | 1000 | 23.517ms | 23.517μs | 19.957μs | 67.195μs |
| computer:memory/write_word | 1000 | 23.463ms | 23.463μs | 18.605μs | 90.759μs |
| computer:alu/int/and | 2000 | 45.541ms | 22.771μs | 10.630μs | 56.495μs |
| computer:instruction/fcvt.s.wu | 1000 | 22.318ms | 22.318μs | 18.234μs | 64.179μs |
| computer:instruction/fmadd | 1000 | 20.917ms | 20.917μs | 17.252μs | 61.645μs |
| computer:alu/int/flip_sign_bit | 9000 | 185.547ms | 20.616μs | 15.138μs | 94.867μs |
| computer:instruction/fadd.s | 1000 | 20.573ms | 20.573μs | 14.718μs | 66.764μs |
| computer:instruction/fmsub | 1000 | 20.066ms | 20.066μs | 16.611μs | 60.944μs |
| computer:alu/int/xor_sign_bit | 1000 | 20.059ms | 20.059μs | 16.000μs | 55.794μs |
| computer:instruction/fdiv.s | 1000 | 19.395ms | 19.395μs | 14.617μs | 55.994μs |
| computer:instruction/div | 1000 | 19.017ms | 19.017μs | 15.929μs | 54.060μs |
| computer:instruction/fsub.s | 1000 | 18.908ms | 18.908μs | 14.066μs | 68.758μs |
| computer:alu/int/copy_sign_bit | 1000 | 17.963ms | 17.963μs | 15.018μs | 37.029μs |
| computer:instruction/flw | 4000 | 71.715ms | 17.929μs | 10.169μs | 83.415μs |
| computer:instruction/fmul.s | 1000 | 17.758ms | 17.758μs | 13.254μs | 43.321μs |
| computer:memory/read_word | 2000 | 35.300ms | 17.650μs | 8.837μs | 50.734μs |
| computer:alu/int/mod_pow2 | 327000 | 5668.535ms | 17.335μs | 14.898μs | 20.267ms |
| computer:alu/int/negate | 3000 | 51.290ms | 17.097μs | 11.151μs | 37.580μs |
| computer:instruction/feq.s | 1000 | 16.696ms | 16.696μs | 12.213μs | 110.145μs |
| computer:instruction/mulh | 1000 | 14.925ms | 14.925μs | 11.792μs | 49.813μs |
| computer:instruction/fmax.s | 1000 | 14.542ms | 14.542μs | 10.880μs | 82.063μs |
| computer:instruction/add | 1000 | 14.349ms | 14.349μs | 11.161μs | 45.575μs |
| computer:instruction/slt | 1000 | 14.137ms | 14.137μs | 11.371μs | 53.289μs |
| computer:instruction/mulhu | 1000 | 14.084ms | 14.084μs | 11.601μs | 45.215μs |
| computer:memory/read_word_float | 4000 | 55.955ms | 13.989μs | 8.867μs | 73.226μs |
| computer:instruction/flt.s | 1000 | 13.012ms | 13.012μs | 10.690μs | 44.593μs |
| computer:instruction/slti | 1000 | 12.926ms | 12.926μs | 10.299μs | 48.550μs |
| computer:instruction/mulhsu | 1000 | 12.729ms | 12.729μs | 10.329μs | 109.483μs |
| computer:alu/float/bits_to_fraction | 4000 | 49.201ms | 12.300μs | 5.150μs | 43.240μs |
| computer:instruction/mul | 1000 | 12.108ms | 12.108μs | 9.718μs | 28.363μs |
| computer:instruction/fle.s | 1000 | 11.974ms | 11.974μs | 9.989μs | 26.900μs |
| computer:memory/write_word_float | 1000 | 11.087ms | 11.087μs | 8.626μs | 43.992μs |
| computer:alu/int/bitwise_op | 103000 | 1121.044ms | 10.884μs | 8.025μs | 11.631ms |
| computer:alu/int/or | 99000 | 1077.481ms | 10.884μs | 8.836μs | 11.632ms |
| computer:instruction/addi | 3003 | 30.846ms | 10.272μs | 2.675μs | 180.606μs |
| computer:alu/int/not | 3000 | 30.350ms | 10.117μs | 7.294μs | 22.522μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 9.928ms | 9.928μs | 7.764μs | 21.851μs |
| computer:alu/int/div | 1000 | 7.268ms | 7.268μs | 5.861μs | 43.030μs |
| computer:alu/int/hw_add | 25000 | 161.341ms | 6.454μs | 4.158μs | 43.942μs |
| computer:alu/float/float_neg | 3000 | 19.125ms | 6.375μs | 2.344μs | 65.653μs |
| computer:alu/float/int_bits_to_float_apply_sign | 4000 | 24.741ms | 6.185μs | 1.423μs | 71.623μs |
| computer:memory/__internal/compute_addr | 12000 | 64.964ms | 5.414μs | 2.855μs | 37.129μs |
| computer:cycle/input/write_keys_to_memory | 76005 | 410.914ms | 5.406μs | 3.867μs | 7.797ms |
| computer:alu/float/float_add | 9000 | 45.145ms | 5.016μs | 2.765μs | 44.373μs |
| computer:alu/int/hw_sub | 644000 | 3165.410ms | 4.915μs | 3.717μs | 11.439ms |
| computer:memory/__internal/read_word_float | 4000 | 16.995ms | 4.249μs | 1.552μs | 11.211μs |
| computer:alu/float/float_floor | 4000 | 16.743ms | 4.186μs | 2.254μs | 29.155μs |
| computer:alu/float/float_div | 18000 | 72.327ms | 4.018μs | 2.605μs | 39.744μs |
| computer:alu/float/float_to_int_trunc | 5000 | 19.319ms | 3.864μs | 2.284μs | 62.487μs |
| computer:memory/__internal/write_word | 3000 | 11.357ms | 3.786μs | 1.222μs | 11.691μs |
| computer:alu/float/float_sub | 120000 | 454.222ms | 3.785μs | 2.655μs | 46.607μs |
| computer:alu/float/int_to_float | 4000 | 14.915ms | 3.729μs | 1.853μs | 34.865μs |
| computer:alu/int/low31 | 238001 | 819.976ms | 3.445μs | 2.935μs | 624.423μs |
| computer:alu/float/float_mul | 197000 | 658.969ms | 3.345μs | 2.575μs | 70.421μs |
| computer:alu/int/hw_mul | 428001 | 1381.504ms | 3.228μs | 2.144μs | 19.668ms |
| computer:alu/int/hw_div | 437001 | 1203.843ms | 2.755μs | 2.305μs | 20.225ms |
| computer:memory/__internal/write_word_float | 1000 | 2.646ms | 2.646μs | 1.673μs | 6.773μs |
| computer:memory/__internal/check_code_write | 4000 | 7.835ms | 1.959μs | 0.672μs | 7.423μs |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 10.597ms | 1.325μs | 0.551μs | 49.793μs |
| computer:alu/int/add | 23004 | 30.425ms | 1.323μs | 0.761μs | 29.696μs |
| computer:memory/__internal/read_word | 12000 | 15.415ms | 1.285μs | 0.521μs | 6.101μs |
| computer:memory/__internal/maybe_materialize | 8000 | 5.108ms | 0.639μs | 0.170μs | 4.428μs |
| computer:alu/int/pow2 | 533000 | 320.440ms | 0.601μs | 0.450μs | 9.891ms |
| computer:debug/print_log | 69004 | 20.832ms | 0.302μs | 0.210μs | 7.113μs |
| computer:alu/stack/pop | 2860004 | 855.147ms | 0.299μs | 0.221μs | 57.107μs |
| computer:alu/stack/push | 2860004 | 757.371ms | 0.265μs | 0.210μs | 68.107μs |
