# 4 instructions, from pc 4060 to 4072
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lui x27, 8192
data modify storage computer:cpu x27 set value 8192
# flw f30, 1456(x27)
data modify storage computer:cpu pc set value 4064
data modify storage computer:alu a set from storage computer:cpu x27
data modify storage computer:alu b set value 1456
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# flt.s x27, f14, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/flt.s
data modify storage computer:cpu x27 set from storage computer:alu result
# beq x27, x0, -1560
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 4076
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2512
return 1
