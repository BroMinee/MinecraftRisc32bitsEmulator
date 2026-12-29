# Performance Report

## Tree (by total time)

<details open>
<summary><b>computer:</b> — ██████████ 100.0% · 199005.654ms · 12 757 823 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| tick | 760 | 63.621ms | 83.711μs | 55.403μs | 276.776μs | ░░░░░░░░░░ 0.0% |
| reset | 1 | 40.108ms | 40.108ms | 40.108ms | 40.108ms | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>alu</b> — ████▎░░░░░ 43.0% · 85602.157ms · 12 333 034 calls</summary>
<blockquote>
<details open>
<summary><b>int</b> — ██▋░░░░░░░ 26.2% · 52049.537ms · 4 307 014 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| shl | 119 000 | 11137.299ms | 93.591μs | 27.200μs | 15.880ms | ▌░░░░░░░░░ 5.6% |
| mod_pow2 | 423 000 | 7306.258ms | 17.272μs | 14.657μs | 11.754ms | ▍░░░░░░░░░ 3.7% |
| mul_unsigned_64 | 3 000 | 5444.171ms | 1.815ms | 1.604ms | 15.604ms | ▎░░░░░░░░░ 2.7% |
| mask_low_bits | 189 000 | 4857.648ms | 25.702μs | 21.600μs | 11.358ms | ▎░░░░░░░░░ 2.4% |
| hw_sub | 806 002 | 3886.226ms | 4.822μs | 3.647μs | 11.740ms | ▎░░░░░░░░░ 2.0% |
| hw_mul | 638 001 | 1967.160ms | 3.083μs | 2.054μs | 11.098ms | ▏░░░░░░░░░ 1.0% |
| mulh | 1 000 | 1856.295ms | 1.856ms | 1.627ms | 13.181ms | ▏░░░░░░░░░ 0.9% |
| mulhsu | 1 000 | 1828.676ms | 1.829ms | 1.658ms | 13.228ms | ▏░░░░░░░░░ 0.9% |
| mulhu | 1 000 | 1809.710ms | 1.810ms | 1.650ms | 15.611ms | ▏░░░░░░░░░ 0.9% |
| hw_div | 617 001 | 1669.006ms | 2.705μs | 2.274μs | 3.116ms | ▏░░░░░░░░░ 0.8% |
| mul_unsigned_64_step | 48 000 | 1553.195ms | 32.358μs | 26.178μs | 142.054μs | ▏░░░░░░░░░ 0.8% |
| bitwise_op | 103 000 | 1376.500ms | 13.364μs | 7.834μs | 150.441μs | ▏░░░░░░░░░ 0.7% |
| shr_u | 28 000 | 1356.549ms | 48.448μs | 27.091μs | 13.648ms | ▏░░░░░░░░░ 0.7% |
| or | 99 000 | 1312.002ms | 13.253μs | 8.626μs | 115.806μs | ▏░░░░░░░░░ 0.7% |
| low31 | 334 001 | 1158.828ms | 3.470μs | 2.865μs | 11.332ms | ░░░░░░░░░░ 0.6% |
| hw_add | 133 002 | 774.860ms | 5.826μs | 3.757μs | 57.086μs | ░░░░░░░░░░ 0.4% |
| div_rem_unsigned | 2 000 | 570.225ms | 285.112μs | 236.220μs | 525.159μs | ░░░░░░░░░░ 0.3% |
| pow2 | 683 000 | 414.435ms | 0.607μs | 0.440μs | 9.238ms | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 309.674ms | 309.674μs | 279.822μs | 531.440μs | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 273.086ms | 273.086μs | 244.485μs | 499.260μs | ░░░░░░░░░░ 0.1% |
| compare_unsigned | 4 000 | 215.836ms | 53.959μs | 35.266μs | 129.281μs | ░░░░░░░░░░ 0.1% |
| flip_sign_bit | 9 002 | 200.253ms | 22.245μs | 14.907μs | 85.600μs | ░░░░░░░░░░ 0.1% |
| shr_s | 2 000 | 112.067ms | 56.034μs | 45.555μs | 137.466μs | ░░░░░░░░░░ 0.1% |
| xor | 2 000 | 108.042ms | 54.021μs | 30.537μs | 153.546μs | ░░░░░░░░░░ 0.1% |
| sub | 3 000 | 88.335ms | 29.445μs | 17.643μs | 208.418μs | ░░░░░░░░░░ 0.0% |
| add | 41 004 | 72.025ms | 1.757μs | 0.741μs | 30.858μs | ░░░░░░░░░░ 0.0% |
| negate | 3 000 | 58.334ms | 19.445μs | 12.102μs | 169.696μs | ░░░░░░░░░░ 0.0% |
| and | 2 000 | 54.957ms | 27.478μs | 19.806μs | 74.068μs | ░░░░░░░░░░ 0.0% |
| copy_negated_sign_bit | 1 000 | 54.736ms | 54.736μs | 46.406μs | 105.005μs | ░░░░░░░░░░ 0.0% |
| sign_extend_16 | 1 000 | 37.818ms | 37.818μs | 33.162μs | 99.596μs | ░░░░░░░░░░ 0.0% |
| sign_extend_8 | 1 000 | 37.614ms | 37.614μs | 33.031μs | 66.724μs | ░░░░░░░░░░ 0.0% |
| clear_bit0 | 1 001 | 34.259ms | 34.225μs | 17.964μs | 104.976μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 32.919ms | 32.919μs | 26.299μs | 73.016μs | ░░░░░░░░░░ 0.0% |
| not | 3 000 | 32.743ms | 10.914μs | 7.614μs | 128.319μs | ░░░░░░░░░░ 0.0% |
| xor_sign_bit | 1 000 | 21.517ms | 21.517μs | 17.422μs | 49.592μs | ░░░░░░░░░░ 0.0% |
| copy_sign_bit | 1 000 | 18.915ms | 18.915μs | 15.388μs | 45.625μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 7.363ms | 7.363μs | 4.969μs | 16.270μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>float</b> — █▋░░░░░░░░ 15.8% · 31427.811ms · 400 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| float_to_raw_int_bits | 8 000 | 15547.378ms | 1.943ms | 1.705ms | 17.868ms | ▊░░░░░░░░░ 7.8% |
| extract_mantissa_bits | 8 000 | 13466.603ms | 1.683ms | 1.488ms | 17.520ms | ▋░░░░░░░░░ 6.8% |
| float_mul | 197 000 | 679.020ms | 3.447μs | 2.545μs | 10.457ms | ░░░░░░░░░░ 0.3% |
| int_bits_to_float | 4 000 | 656.680ms | 164.170μs | 125.093μs | 377.664μs | ░░░░░░░░░░ 0.3% |
| float_sub | 120 000 | 481.478ms | 4.012μs | 2.615μs | 11.898ms | ░░░░░░░░░░ 0.2% |
| float_round_to_int | 2 000 | 124.326ms | 62.163μs | 28.092μs | 184.153μs | ░░░░░░░░░░ 0.1% |
| float_div | 18 000 | 110.685ms | 6.149μs | 2.574μs | 28.493μs | ░░░░░░░░░░ 0.1% |
| float_to_unsigned_int | 1 000 | 86.293ms | 86.293μs | 69.479μs | 171.279μs | ░░░░░░░░░░ 0.0% |
| float_add | 9 000 | 72.837ms | 8.093μs | 2.765μs | 27.782μs | ░░░░░░░░░░ 0.0% |
| bits_to_fraction | 4 000 | 63.482ms | 15.870μs | 11.752μs | 41.347μs | ░░░░░░░░░░ 0.0% |
| int_bits_to_float_apply_sign | 4 000 | 30.955ms | 7.739μs | 3.216μs | 40.385μs | ░░░░░░░░░░ 0.0% |
| float_to_raw_int_bits_scale_up | 8 000 | 21.908ms | 2.738μs | 1.603μs | 25.027μs | ░░░░░░░░░░ 0.0% |
| float_neg | 3 000 | 21.265ms | 7.088μs | 2.304μs | 43.521μs | ░░░░░░░░░░ 0.0% |
| float_to_int_trunc | 5 000 | 19.787ms | 3.957μs | 2.234μs | 20.498μs | ░░░░░░░░░░ 0.0% |
| float_floor | 4 000 | 17.174ms | 4.293μs | 2.214μs | 22.261μs | ░░░░░░░░░░ 0.0% |
| int_to_float | 4 000 | 16.968ms | 4.242μs | 1.803μs | 19.667μs | ░░░░░░░░░░ 0.0% |
| unsigned_int_to_float | 1 000 | 10.974ms | 10.974μs | 8.405μs | 25.207μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>stack</b> — ▏░░░░░░░░░ 1.1% · 2124.808ms · 7 626 020 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| pop | 3 813 010 | 1128.421ms | 0.296μs | 0.220μs | 3.111ms | ░░░░░░░░░░ 0.6% |
| push | 3 813 010 | 996.387ms | 0.261μs | 0.210μs | 75.590μs | ░░░░░░░░░░ 0.5% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>cycle</b> — ██▉░░░░░░░ 28.4% · 56612.870ms · 228 016 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| do_cycle | 76 005 | 28627.731ms | 376.656μs | 10.870μs | 20.243ms | █▌░░░░░░░░ 14.4% |
| run_predecoded | 76 005 | 27414.947ms | 360.699μs | 3.246μs | 20.183ms | █▍░░░░░░░░ 13.8% |

<details open>
<summary><b>input</b> — ░░░░░░░░░░ 0.3% · 570.111ms · 76 005 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_keys_to_memory | 76 005 | 570.111ms | 7.501μs | 3.817μs | 95.979μs | ░░░░░░░░░░ 0.3% |

</blockquote>
</details>

<details open>
<summary><b>stdout</b> — ░░░░░░░░░░ 0.0% · 80.781μs · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_ascii | 1 | 80.781μs | 80.781μs | 80.781μs | 80.781μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>tests</b> — █▌░░░░░░░░ 14.5% · 28846.027ms · 1 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| benchmark_load_run | 1 | 28846.027ms | 28846.027ms | 28846.027ms | 28846.027ms | █▌░░░░░░░░ 14.5% |

</blockquote>
</details>

<details open>
<summary><b>instruction</b> — █▍░░░░░░░░ 13.4% · 26603.175ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| fsgnj.s | 1 000 | 4217.676ms | 4.218ms | 3.871ms | 17.379ms | ▎░░░░░░░░░ 2.1% |
| fsgnjn.s | 1 000 | 4088.380ms | 4.088ms | 3.785ms | 9.026ms | ▎░░░░░░░░░ 2.1% |
| fsgnjx.s | 1 000 | 4053.698ms | 4.054ms | 3.731ms | 20.165ms | ▎░░░░░░░░░ 2.0% |
| fclass.s | 1 000 | 2224.388ms | 2.224ms | 2.032ms | 14.707ms | ▏░░░░░░░░░ 1.1% |
| fmv.x.w | 1 000 | 2016.275ms | 2.016ms | 1.801ms | 17.764ms | ▏░░░░░░░░░ 1.0% |
| mulhsu | 1 000 | 1882.769ms | 1.883ms | 1.699ms | 13.276ms | ▏░░░░░░░░░ 0.9% |
| mulh | 1 000 | 1870.876ms | 1.871ms | 1.640ms | 13.195ms | ▏░░░░░░░░░ 0.9% |
| mulhu | 1 000 | 1869.467ms | 1.869ms | 1.698ms | 15.666ms | ▏░░░░░░░░░ 0.9% |
| sb | 1 000 | 329.979ms | 329.979μs | 282.517μs | 624.063μs | ░░░░░░░░░░ 0.2% |
| divu | 1 000 | 326.755ms | 326.755μs | 292.976μs | 577.907μs | ░░░░░░░░░░ 0.2% |
| remu | 1 000 | 289.729ms | 289.729μs | 258.552μs | 556.818μs | ░░░░░░░░░░ 0.1% |
| sh | 1 000 | 250.442ms | 250.442μs | 214.490μs | 436.183μs | ░░░░░░░░░░ 0.1% |
| fmv.w.x | 1 000 | 173.389ms | 173.389μs | 136.434μs | 356.253μs | ░░░░░░░░░░ 0.1% |
| lb | 1 000 | 153.812ms | 153.812μs | 133.419μs | 290.221μs | ░░░░░░░░░░ 0.1% |
| sll | 1 000 | 148.416ms | 148.416μs | 126.266μs | 389.326μs | ░░░░░░░░░░ 0.1% |
| slli | 1 000 | 138.404ms | 138.404μs | 107.210μs | 309.337μs | ░░░░░░░░░░ 0.1% |
| lh | 1 000 | 130.865ms | 130.865μs | 114.133μs | 229.558μs | ░░░░░░░░░░ 0.1% |
| fcvt.w.s | 1 000 | 126.543ms | 126.543μs | 103.182μs | 265.905μs | ░░░░░░░░░░ 0.1% |
| lw | 2 000 | 122.695ms | 61.348μs | 25.598μs | 411.827μs | ░░░░░░░░░░ 0.1% |
| srl | 1 000 | 109.364ms | 109.364μs | 92.191μs | 212.927μs | ░░░░░░░░░░ 0.1% |
| fcvt.wu.s | 1 000 | 107.764ms | 107.764μs | 83.285μs | 271.826μs | ░░░░░░░░░░ 0.1% |
| lbu | 1 000 | 99.903ms | 99.903μs | 84.407μs | 213.558μs | ░░░░░░░░░░ 0.1% |
| sra | 1 000 | 96.559ms | 96.559μs | 83.486μs | 202.277μs | ░░░░░░░░░░ 0.0% |
| bltu | 1 000 | 96.528ms | 96.528μs | 79.699μs | 217.004μs | ░░░░░░░░░░ 0.0% |
| srli | 1 000 | 89.752ms | 89.752μs | 74.228μs | 209.060μs | ░░░░░░░░░░ 0.0% |
| lhu | 1 000 | 83.267ms | 83.267μs | 70.782μs | 168.795μs | ░░░░░░░░░░ 0.0% |
| flw | 4 000 | 78.241ms | 19.560μs | 10.359μs | 115.816μs | ░░░░░░░░░░ 0.0% |
| fmin.s | 1 000 | 73.837ms | 73.837μs | 48.580μs | 333.121μs | ░░░░░░░░░░ 0.0% |
| srai | 1 000 | 73.635ms | 73.635μs | 63.879μs | 165.759μs | ░░░░░░░░░░ 0.0% |
| xori | 1 000 | 72.330ms | 72.330μs | 50.234μs | 209.741μs | ░░░░░░░░░░ 0.0% |
| sltu | 1 000 | 72.320ms | 72.320μs | 59.801μs | 136.404μs | ░░░░░░░░░░ 0.0% |
| div | 1 000 | 68.789ms | 68.789μs | 38.161μs | 180.065μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.w | 1 000 | 65.082ms | 65.082μs | 45.455μs | 180.817μs | ░░░░░░░░░░ 0.0% |
| sltiu | 1 000 | 65.051ms | 65.051μs | 52.668μs | 156.211μs | ░░░░░░░░░░ 0.0% |
| xor | 1 000 | 62.816ms | 62.816μs | 45.986μs | 148.487μs | ░░░░░░░░░░ 0.0% |
| bgeu | 1 000 | 61.759ms | 61.759μs | 51.055μs | 146.864μs | ░░░░░░░░░░ 0.0% |
| rem | 1 000 | 60.773ms | 60.773μs | 46.296μs | 194.733μs | ░░░░░░░░░░ 0.0% |
| jalr | 1 001 | 60.121ms | 60.061μs | 22.422μs | 187.700μs | ░░░░░░░░░░ 0.0% |
| or | 1 000 | 47.708ms | 47.708μs | 26.750μs | 127.638μs | ░░░░░░░░░░ 0.0% |
| sub | 1 000 | 45.666ms | 45.666μs | 37.821μs | 548.131μs | ░░░░░░░░░░ 0.0% |
| addi | 3 003 | 43.440ms | 14.466μs | 2.685μs | 96.841μs | ░░░░░░░░░░ 0.0% |
| andi | 1 000 | 41.886ms | 41.886μs | 33.763μs | 206.074μs | ░░░░░░░░░░ 0.0% |
| and | 1 000 | 40.627ms | 40.627μs | 31.068μs | 115.795μs | ░░░░░░░░░░ 0.0% |
| sw | 1 000 | 40.333ms | 40.333μs | 31.689μs | 135.202μs | ░░░░░░░░░░ 0.0% |
| ori | 1 000 | 40.032ms | 40.032μs | 23.694μs | 114.233μs | ░░░░░░░░░░ 0.0% |
| fnmsub | 1 000 | 33.454ms | 33.454μs | 27.932μs | 91.761μs | ░░░░░░░░░░ 0.0% |
| fsw | 1 000 | 28.712ms | 28.712μs | 22.943μs | 89.317μs | ░░░░░░░░░░ 0.0% |
| feq.s | 1 000 | 27.459ms | 27.459μs | 16.981μs | 112.119μs | ░░░░░░░░░░ 0.0% |
| fcvt.s.wu | 1 000 | 26.237ms | 26.237μs | 19.696μs | 121.797μs | ░░░░░░░░░░ 0.0% |
| fadd.s | 1 000 | 26.129ms | 26.129μs | 21.070μs | 70.592μs | ░░░░░░░░░░ 0.0% |
| fnmadd | 1 000 | 26.102ms | 26.102μs | 20.769μs | 131.916μs | ░░░░░░░░░░ 0.0% |
| fmadd | 1 000 | 24.570ms | 24.570μs | 19.526μs | 64.520μs | ░░░░░░░░░░ 0.0% |
| fsub.s | 1 000 | 23.487ms | 23.487μs | 19.046μs | 65.081μs | ░░░░░░░░░░ 0.0% |
| fmul.s | 1 000 | 23.409ms | 23.409μs | 18.825μs | 52.688μs | ░░░░░░░░░░ 0.0% |
| fdiv.s | 1 000 | 23.059ms | 23.059μs | 17.853μs | 88.104μs | ░░░░░░░░░░ 0.0% |
| fmsub | 1 000 | 22.333ms | 22.333μs | 17.863μs | 57.657μs | ░░░░░░░░░░ 0.0% |
| slt | 1 000 | 17.317ms | 17.317μs | 12.464μs | 58.149μs | ░░░░░░░░░░ 0.0% |
| add | 1 000 | 17.049ms | 17.049μs | 12.975μs | 67.786μs | ░░░░░░░░░░ 0.0% |
| fmax.s | 1 000 | 16.960ms | 16.960μs | 11.662μs | 108.542μs | ░░░░░░░░░░ 0.0% |
| flt.s | 1 000 | 14.473ms | 14.473μs | 11.291μs | 52.368μs | ░░░░░░░░░░ 0.0% |
| slti | 1 000 | 14.262ms | 14.262μs | 11.050μs | 145.912μs | ░░░░░░░░░░ 0.0% |
| mul | 1 000 | 13.455ms | 13.455μs | 10.359μs | 96.750μs | ░░░░░░░░░░ 0.0% |
| fle.s | 1 000 | 12.564ms | 12.564μs | 9.968μs | 45.735μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>memory</b> — ░░░░░░░░░░ 0.6% · 1167.514ms · 58 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| write_byte | 1 000 | 306.796ms | 306.796μs | 262.890μs | 545.897μs | ░░░░░░░░░░ 0.2% |
| write_half | 1 000 | 237.392ms | 237.392μs | 203.259μs | 417.988μs | ░░░░░░░░░░ 0.1% |
| read_byte | 2 000 | 187.211ms | 93.605μs | 74.549μs | 210.953μs | ░░░░░░░░░░ 0.1% |
| read_half | 2 000 | 147.835ms | 73.917μs | 60.383μs | 150.009μs | ░░░░░░░░░░ 0.1% |
| read_word_float | 4 000 | 60.817ms | 15.204μs | 8.987μs | 95.818μs | ░░░░░░░░░░ 0.0% |
| read_word | 2 000 | 41.503ms | 20.751μs | 10.550μs | 72.535μs | ░░░░░░░░░░ 0.0% |
| write_word | 1 000 | 28.055ms | 28.055μs | 21.660μs | 122.328μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 14.765ms | 14.765μs | 10.910μs | 34.635μs | ░░░░░░░░░░ 0.0% |

<details open>
<summary><b>__internal</b> — ░░░░░░░░░░ 0.1% · 143.140ms · 44 000 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| compute_addr | 12 000 | 72.764ms | 6.064μs | 2.795μs | 54.722μs | ░░░░░░░░░░ 0.0% |
| read_word_float | 4 000 | 19.191ms | 4.798μs | 1.623μs | 15.248μs | ░░░░░░░░░░ 0.0% |
| read_word | 12 000 | 17.786ms | 1.482μs | 0.520μs | 16.751μs | ░░░░░░░░░░ 0.0% |
| write_word | 3 000 | 13.200ms | 4.400μs | 1.794μs | 13.455μs | ░░░░░░░░░░ 0.0% |
| check_code_write | 4 000 | 11.067ms | 2.767μs | 0.641μs | 10.910μs | ░░░░░░░░░░ 0.0% |
| maybe_materialize | 8 000 | 6.180ms | 0.773μs | 0.170μs | 6.833μs | ░░░░░░░░░░ 0.0% |
| write_word_float | 1 000 | 2.953ms | 2.953μs | 1.954μs | 7.124μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>

<details open>
<summary><b>screen</b> — ░░░░░░░░░░ 0.0% · 41.534ms · 3 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| init_screen | 1 | 39.144ms | 39.144ms | 39.144ms | 39.144ms | ░░░░░░░░░░ 0.0% |
| build_frame | 1 | 1.387ms | 1.387ms | 1.387ms | 1.387ms | ░░░░░░░░░░ 0.0% |
| build_floor | 1 | 1.002ms | 1.002ms | 1.002ms | 1.002ms | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

<details open>
<summary><b>debug</b> — ░░░░░░░░░░ 0.0% · 28.649ms · 69 004 calls</summary>
<blockquote>

| Function | Count | Total | Avg | Min | Max | Weight % |
|---|--:|--:|--:|--:|--:|---|
| print_log | 69 004 | 28.649ms | 0.415μs | 0.200μs | 27.271μs | ░░░░░░░░░░ 0.0% |

</blockquote>
</details>

</blockquote>
</details>


## By Average Time (descending)

| Instruction | Count | Total | Average | Min | Max |
|---|---|---|---|---|---|
| computer:tests/benchmark_load_run | 1 | 28846.027ms | 28846.027ms | 28846.027ms | 28846.027ms |
| computer:reset | 1 | 40.108ms | 40.108ms | 40.108ms | 40.108ms |
| computer:screen/init_screen | 1 | 39.144ms | 39.144ms | 39.144ms | 39.144ms |
| computer:instruction/fsgnj.s | 1000 | 4217.676ms | 4.218ms | 3.871ms | 17.379ms |
| computer:instruction/fsgnjn.s | 1000 | 4088.380ms | 4.088ms | 3.785ms | 9.026ms |
| computer:instruction/fsgnjx.s | 1000 | 4053.698ms | 4.054ms | 3.731ms | 20.165ms |
| computer:instruction/fclass.s | 1000 | 2224.388ms | 2.224ms | 2.032ms | 14.707ms |
| computer:instruction/fmv.x.w | 1000 | 2016.275ms | 2.016ms | 1.801ms | 17.764ms |
| computer:alu/float/float_to_raw_int_bits | 8000 | 15547.378ms | 1.943ms | 1.705ms | 17.868ms |
| computer:instruction/mulhsu | 1000 | 1882.769ms | 1.883ms | 1.699ms | 13.276ms |
| computer:instruction/mulh | 1000 | 1870.876ms | 1.871ms | 1.640ms | 13.195ms |
| computer:instruction/mulhu | 1000 | 1869.467ms | 1.869ms | 1.698ms | 15.666ms |
| computer:alu/int/mulh | 1000 | 1856.295ms | 1.856ms | 1.627ms | 13.181ms |
| computer:alu/int/mulhsu | 1000 | 1828.676ms | 1.829ms | 1.658ms | 13.228ms |
| computer:alu/int/mul_unsigned_64 | 3000 | 5444.171ms | 1.815ms | 1.604ms | 15.604ms |
| computer:alu/int/mulhu | 1000 | 1809.710ms | 1.810ms | 1.650ms | 15.611ms |
| computer:alu/float/extract_mantissa_bits | 8000 | 13466.603ms | 1.683ms | 1.488ms | 17.520ms |
| computer:screen/build_frame | 1 | 1.387ms | 1.387ms | 1.387ms | 1.387ms |
| computer:screen/build_floor | 1 | 1.002ms | 1.002ms | 1.002ms | 1.002ms |
| computer:cycle/do_cycle | 76005 | 28627.731ms | 376.656μs | 10.870μs | 20.243ms |
| computer:cycle/run_predecoded | 76005 | 27414.947ms | 360.699μs | 3.246μs | 20.183ms |
| computer:instruction/sb | 1000 | 329.979ms | 329.979μs | 282.517μs | 624.063μs |
| computer:instruction/divu | 1000 | 326.755ms | 326.755μs | 292.976μs | 577.907μs |
| computer:alu/int/divu | 1000 | 309.674ms | 309.674μs | 279.822μs | 531.440μs |
| computer:memory/write_byte | 1000 | 306.796ms | 306.796μs | 262.890μs | 545.897μs |
| computer:instruction/remu | 1000 | 289.729ms | 289.729μs | 258.552μs | 556.818μs |
| computer:alu/int/div_rem_unsigned | 2000 | 570.225ms | 285.112μs | 236.220μs | 525.159μs |
| computer:alu/int/remu | 1000 | 273.086ms | 273.086μs | 244.485μs | 499.260μs |
| computer:instruction/sh | 1000 | 250.442ms | 250.442μs | 214.490μs | 436.183μs |
| computer:memory/write_half | 1000 | 237.392ms | 237.392μs | 203.259μs | 417.988μs |
| computer:instruction/fmv.w.x | 1000 | 173.389ms | 173.389μs | 136.434μs | 356.253μs |
| computer:alu/float/int_bits_to_float | 4000 | 656.680ms | 164.170μs | 125.093μs | 377.664μs |
| computer:instruction/lb | 1000 | 153.812ms | 153.812μs | 133.419μs | 290.221μs |
| computer:instruction/sll | 1000 | 148.416ms | 148.416μs | 126.266μs | 389.326μs |
| computer:instruction/slli | 1000 | 138.404ms | 138.404μs | 107.210μs | 309.337μs |
| computer:instruction/lh | 1000 | 130.865ms | 130.865μs | 114.133μs | 229.558μs |
| computer:instruction/fcvt.w.s | 1000 | 126.543ms | 126.543μs | 103.182μs | 265.905μs |
| computer:instruction/srl | 1000 | 109.364ms | 109.364μs | 92.191μs | 212.927μs |
| computer:instruction/fcvt.wu.s | 1000 | 107.764ms | 107.764μs | 83.285μs | 271.826μs |
| computer:instruction/lbu | 1000 | 99.903ms | 99.903μs | 84.407μs | 213.558μs |
| computer:instruction/sra | 1000 | 96.559ms | 96.559μs | 83.486μs | 202.277μs |
| computer:instruction/bltu | 1000 | 96.528ms | 96.528μs | 79.699μs | 217.004μs |
| computer:memory/read_byte | 2000 | 187.211ms | 93.605μs | 74.549μs | 210.953μs |
| computer:alu/int/shl | 119000 | 11137.299ms | 93.591μs | 27.200μs | 15.880ms |
| computer:instruction/srli | 1000 | 89.752ms | 89.752μs | 74.228μs | 209.060μs |
| computer:alu/float/float_to_unsigned_int | 1000 | 86.293ms | 86.293μs | 69.479μs | 171.279μs |
| computer:tick | 760 | 63.621ms | 83.711μs | 55.403μs | 276.776μs |
| computer:instruction/lhu | 1000 | 83.267ms | 83.267μs | 70.782μs | 168.795μs |
| computer:cycle/stdout/init_ascii | 1 | 80.781μs | 80.781μs | 80.781μs | 80.781μs |
| computer:memory/read_half | 2000 | 147.835ms | 73.917μs | 60.383μs | 150.009μs |
| computer:instruction/fmin.s | 1000 | 73.837ms | 73.837μs | 48.580μs | 333.121μs |
| computer:instruction/srai | 1000 | 73.635ms | 73.635μs | 63.879μs | 165.759μs |
| computer:instruction/xori | 1000 | 72.330ms | 72.330μs | 50.234μs | 209.741μs |
| computer:instruction/sltu | 1000 | 72.320ms | 72.320μs | 59.801μs | 136.404μs |
| computer:instruction/div | 1000 | 68.789ms | 68.789μs | 38.161μs | 180.065μs |
| computer:instruction/fcvt.s.w | 1000 | 65.082ms | 65.082μs | 45.455μs | 180.817μs |
| computer:instruction/sltiu | 1000 | 65.051ms | 65.051μs | 52.668μs | 156.211μs |
| computer:instruction/xor | 1000 | 62.816ms | 62.816μs | 45.986μs | 148.487μs |
| computer:alu/float/float_round_to_int | 2000 | 124.326ms | 62.163μs | 28.092μs | 184.153μs |
| computer:instruction/bgeu | 1000 | 61.759ms | 61.759μs | 51.055μs | 146.864μs |
| computer:instruction/lw | 2000 | 122.695ms | 61.348μs | 25.598μs | 411.827μs |
| computer:instruction/rem | 1000 | 60.773ms | 60.773μs | 46.296μs | 194.733μs |
| computer:instruction/jalr | 1001 | 60.121ms | 60.061μs | 22.422μs | 187.700μs |
| computer:alu/int/shr_s | 2000 | 112.067ms | 56.034μs | 45.555μs | 137.466μs |
| computer:alu/int/copy_negated_sign_bit | 1000 | 54.736ms | 54.736μs | 46.406μs | 105.005μs |
| computer:alu/int/xor | 2000 | 108.042ms | 54.021μs | 30.537μs | 153.546μs |
| computer:alu/int/compare_unsigned | 4000 | 215.836ms | 53.959μs | 35.266μs | 129.281μs |
| computer:alu/int/shr_u | 28000 | 1356.549ms | 48.448μs | 27.091μs | 13.648ms |
| computer:instruction/or | 1000 | 47.708ms | 47.708μs | 26.750μs | 127.638μs |
| computer:instruction/sub | 1000 | 45.666ms | 45.666μs | 37.821μs | 548.131μs |
| computer:instruction/andi | 1000 | 41.886ms | 41.886μs | 33.763μs | 206.074μs |
| computer:instruction/and | 1000 | 40.627ms | 40.627μs | 31.068μs | 115.795μs |
| computer:instruction/sw | 1000 | 40.333ms | 40.333μs | 31.689μs | 135.202μs |
| computer:instruction/ori | 1000 | 40.032ms | 40.032μs | 23.694μs | 114.233μs |
| computer:alu/int/sign_extend_16 | 1000 | 37.818ms | 37.818μs | 33.162μs | 99.596μs |
| computer:alu/int/sign_extend_8 | 1000 | 37.614ms | 37.614μs | 33.031μs | 66.724μs |
| computer:alu/int/clear_bit0 | 1001 | 34.259ms | 34.225μs | 17.964μs | 104.976μs |
| computer:instruction/fnmsub | 1000 | 33.454ms | 33.454μs | 27.932μs | 91.761μs |
| computer:alu/int/rem | 1000 | 32.919ms | 32.919μs | 26.299μs | 73.016μs |
| computer:alu/int/mul_unsigned_64_step | 48000 | 1553.195ms | 32.358μs | 26.178μs | 142.054μs |
| computer:alu/int/sub | 3000 | 88.335ms | 29.445μs | 17.643μs | 208.418μs |
| computer:instruction/fsw | 1000 | 28.712ms | 28.712μs | 22.943μs | 89.317μs |
| computer:memory/write_word | 1000 | 28.055ms | 28.055μs | 21.660μs | 122.328μs |
| computer:alu/int/and | 2000 | 54.957ms | 27.478μs | 19.806μs | 74.068μs |
| computer:instruction/feq.s | 1000 | 27.459ms | 27.459μs | 16.981μs | 112.119μs |
| computer:instruction/fcvt.s.wu | 1000 | 26.237ms | 26.237μs | 19.696μs | 121.797μs |
| computer:instruction/fadd.s | 1000 | 26.129ms | 26.129μs | 21.070μs | 70.592μs |
| computer:instruction/fnmadd | 1000 | 26.102ms | 26.102μs | 20.769μs | 131.916μs |
| computer:alu/int/mask_low_bits | 189000 | 4857.648ms | 25.702μs | 21.600μs | 11.358ms |
| computer:instruction/fmadd | 1000 | 24.570ms | 24.570μs | 19.526μs | 64.520μs |
| computer:instruction/fsub.s | 1000 | 23.487ms | 23.487μs | 19.046μs | 65.081μs |
| computer:instruction/fmul.s | 1000 | 23.409ms | 23.409μs | 18.825μs | 52.688μs |
| computer:instruction/fdiv.s | 1000 | 23.059ms | 23.059μs | 17.853μs | 88.104μs |
| computer:instruction/fmsub | 1000 | 22.333ms | 22.333μs | 17.863μs | 57.657μs |
| computer:alu/int/flip_sign_bit | 9002 | 200.253ms | 22.245μs | 14.907μs | 85.600μs |
| computer:alu/int/xor_sign_bit | 1000 | 21.517ms | 21.517μs | 17.422μs | 49.592μs |
| computer:memory/read_word | 2000 | 41.503ms | 20.751μs | 10.550μs | 72.535μs |
| computer:instruction/flw | 4000 | 78.241ms | 19.560μs | 10.359μs | 115.816μs |
| computer:alu/int/negate | 3000 | 58.334ms | 19.445μs | 12.102μs | 169.696μs |
| computer:alu/int/copy_sign_bit | 1000 | 18.915ms | 18.915μs | 15.388μs | 45.625μs |
| computer:instruction/slt | 1000 | 17.317ms | 17.317μs | 12.464μs | 58.149μs |
| computer:alu/int/mod_pow2 | 423000 | 7306.258ms | 17.272μs | 14.657μs | 11.754ms |
| computer:instruction/add | 1000 | 17.049ms | 17.049μs | 12.975μs | 67.786μs |
| computer:instruction/fmax.s | 1000 | 16.960ms | 16.960μs | 11.662μs | 108.542μs |
| computer:alu/float/bits_to_fraction | 4000 | 63.482ms | 15.870μs | 11.752μs | 41.347μs |
| computer:memory/read_word_float | 4000 | 60.817ms | 15.204μs | 8.987μs | 95.818μs |
| computer:memory/write_word_float | 1000 | 14.765ms | 14.765μs | 10.910μs | 34.635μs |
| computer:instruction/flt.s | 1000 | 14.473ms | 14.473μs | 11.291μs | 52.368μs |
| computer:instruction/addi | 3003 | 43.440ms | 14.466μs | 2.685μs | 96.841μs |
| computer:instruction/slti | 1000 | 14.262ms | 14.262μs | 11.050μs | 145.912μs |
| computer:instruction/mul | 1000 | 13.455ms | 13.455μs | 10.359μs | 96.750μs |
| computer:alu/int/bitwise_op | 103000 | 1376.500ms | 13.364μs | 7.834μs | 150.441μs |
| computer:alu/int/or | 99000 | 1312.002ms | 13.253μs | 8.626μs | 115.806μs |
| computer:instruction/fle.s | 1000 | 12.564ms | 12.564μs | 9.968μs | 45.735μs |
| computer:alu/float/unsigned_int_to_float | 1000 | 10.974ms | 10.974μs | 8.405μs | 25.207μs |
| computer:alu/int/not | 3000 | 32.743ms | 10.914μs | 7.614μs | 128.319μs |
| computer:alu/float/float_add | 9000 | 72.837ms | 8.093μs | 2.765μs | 27.782μs |
| computer:alu/float/int_bits_to_float_apply_sign | 4000 | 30.955ms | 7.739μs | 3.216μs | 40.385μs |
| computer:cycle/input/write_keys_to_memory | 76005 | 570.111ms | 7.501μs | 3.817μs | 95.979μs |
| computer:alu/int/div | 1000 | 7.363ms | 7.363μs | 4.969μs | 16.270μs |
| computer:alu/float/float_neg | 3000 | 21.265ms | 7.088μs | 2.304μs | 43.521μs |
| computer:alu/float/float_div | 18000 | 110.685ms | 6.149μs | 2.574μs | 28.493μs |
| computer:memory/__internal/compute_addr | 12000 | 72.764ms | 6.064μs | 2.795μs | 54.722μs |
| computer:alu/int/hw_add | 133002 | 774.860ms | 5.826μs | 3.757μs | 57.086μs |
| computer:alu/int/hw_sub | 806002 | 3886.226ms | 4.822μs | 3.647μs | 11.740ms |
| computer:memory/__internal/read_word_float | 4000 | 19.191ms | 4.798μs | 1.623μs | 15.248μs |
| computer:memory/__internal/write_word | 3000 | 13.200ms | 4.400μs | 1.794μs | 13.455μs |
| computer:alu/float/float_floor | 4000 | 17.174ms | 4.293μs | 2.214μs | 22.261μs |
| computer:alu/float/int_to_float | 4000 | 16.968ms | 4.242μs | 1.803μs | 19.667μs |
| computer:alu/float/float_sub | 120000 | 481.478ms | 4.012μs | 2.615μs | 11.898ms |
| computer:alu/float/float_to_int_trunc | 5000 | 19.787ms | 3.957μs | 2.234μs | 20.498μs |
| computer:alu/int/low31 | 334001 | 1158.828ms | 3.470μs | 2.865μs | 11.332ms |
| computer:alu/float/float_mul | 197000 | 679.020ms | 3.447μs | 2.545μs | 10.457ms |
| computer:alu/int/hw_mul | 638001 | 1967.160ms | 3.083μs | 2.054μs | 11.098ms |
| computer:memory/__internal/write_word_float | 1000 | 2.953ms | 2.953μs | 1.954μs | 7.124μs |
| computer:memory/__internal/check_code_write | 4000 | 11.067ms | 2.767μs | 0.641μs | 10.910μs |
| computer:alu/float/float_to_raw_int_bits_scale_up | 8000 | 21.908ms | 2.738μs | 1.603μs | 25.027μs |
| computer:alu/int/hw_div | 617001 | 1669.006ms | 2.705μs | 2.274μs | 3.116ms |
| computer:alu/int/add | 41004 | 72.025ms | 1.757μs | 0.741μs | 30.858μs |
| computer:memory/__internal/read_word | 12000 | 17.786ms | 1.482μs | 0.520μs | 16.751μs |
| computer:memory/__internal/maybe_materialize | 8000 | 6.180ms | 0.773μs | 0.170μs | 6.833μs |
| computer:alu/int/pow2 | 683000 | 414.435ms | 0.607μs | 0.440μs | 9.238ms |
| computer:debug/print_log | 69004 | 28.649ms | 0.415μs | 0.200μs | 27.271μs |
| computer:alu/stack/pop | 3813010 | 1128.421ms | 0.296μs | 0.220μs | 3.111ms |
| computer:alu/stack/push | 3813010 | 996.387ms | 0.261μs | 0.210μs | 75.590μs |
