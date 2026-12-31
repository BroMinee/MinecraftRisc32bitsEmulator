# 4 instructions, from pc 2316 to 2328
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sltiu x12, x11, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x12 set from storage computer:alu result
# sltiu x12, x12, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x12 set from storage computer:alu result
# or x12, x18, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/or
data modify storage computer:cpu x12 set from storage computer:alu result
# bne x12, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 2332
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2352
return 1
