# 9 instructions, from pc 5052 to 5084
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# flw f15, 1812(x15)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1812]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1812}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fdiv.s f14, f10, f15
data modify storage computer:cpu pc set value 5056
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fcvt.w.s x14, f14
data modify storage computer:cpu pc set value 5060
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
function computer:instruction/fcvt.w.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# fcvt.s.w f14, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f14 set from storage computer:alu result
# lui x14, 8192
data modify storage computer:cpu x14 set value 8192
# fnmsub f10, f14, f15, f10
data modify storage computer:cpu pc set value 5072
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f10
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# flw f15, 1820(x14)
data modify storage computer:cpu pc set value 5076
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1820]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:1820}
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flt.s x14, f15, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x14, x0, -208
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 5088
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4876
return 1
