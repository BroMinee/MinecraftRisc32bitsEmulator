# 32 instructions, from pc 144 to 268
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lw x10, 0(x31)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x31
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lh x11, 4(x31)
data modify storage computer:cpu pc set value 148
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:4}
function computer:instruction/fast/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lhu x12, 4(x31)
data modify storage computer:cpu pc set value 152
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:4}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lb x13, 6(x31)
data modify storage computer:cpu pc set value 156
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},6]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:6}
function computer:instruction/fast/lb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x14, 6(x31)
data modify storage computer:cpu pc set value 160
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},6]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:6}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# flw f0, 0(x5)
data modify storage computer:cpu pc set value 164
data modify storage computer:cpu _mem_addr set from storage computer:cpu x5
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# flw f1, 4(x5)
data modify storage computer:cpu pc set value 168
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x5",imm:4}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# flw f2, 8(x5)
data modify storage computer:cpu pc set value 172
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x5",imm:8}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# flw f3, 12(x5)
data modify storage computer:cpu pc set value 176
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x5",imm:12}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f3 set from storage computer:alu result
# fsw f0, 8(x31)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x31",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:184,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:184,rest:22}
# fadd.s f4, f0, f1
data modify storage computer:cpu pc set value 184
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f4 set from storage computer:alu result
# fsub.s f5, f0, f1
data modify storage computer:cpu pc set value 188
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f5 set from storage computer:alu result
# fmul.s f6, f0, f1
data modify storage computer:cpu pc set value 192
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f6 set from storage computer:alu result
# fdiv.s f7, f0, f1
data modify storage computer:cpu pc set value 196
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f7 set from storage computer:alu result
# fmadd f8, f0, f1, f2
data modify storage computer:cpu pc set value 200
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fmsub f9, f0, f1, f2
data modify storage computer:cpu pc set value 204
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# fnmsub f10, f0, f1, f2
data modify storage computer:cpu pc set value 208
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fnmadd f11, f0, f1, f2
data modify storage computer:cpu pc set value 212
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fnmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fsgnj.s f12, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fsgnj.s
data modify storage computer:cpu f12 set from storage computer:alu result
# fsgnjn.s f13, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f13 set from storage computer:alu result
# fsgnjx.s f14, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fsgnjx.s
data modify storage computer:cpu f14 set from storage computer:alu result
# fmin.s f15, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fmin.s
data modify storage computer:cpu f15 set from storage computer:alu result
# fmax.s f16, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fmax.s
data modify storage computer:cpu f16 set from storage computer:alu result
# fcvt.w.s x15, f4
data modify storage computer:cpu pc set value 236
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# fcvt.wu.s x16, f4
data modify storage computer:cpu pc set value 240
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
function computer:instruction/fcvt.wu.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# fmv.x.w x17, f4
data modify storage computer:cpu pc set value 244
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
function computer:instruction/fmv.x.w
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# fcvt.s.w f17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f17 set from storage computer:alu result
# fcvt.s.wu f18, x16
data modify storage computer:cpu pc set value 252
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
function computer:instruction/fcvt.s.wu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# fmv.w.x f19, x17
data modify storage computer:cpu pc set value 256
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# feq.s x9, f0, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/feq.s
data modify storage computer:cpu x9 set from storage computer:alu result
# flt.s x18, f0, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/flt.s
data modify storage computer:cpu x18 set from storage computer:alu result
# fle.s x19, f3, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f3
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fle.s
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 272
return 1
