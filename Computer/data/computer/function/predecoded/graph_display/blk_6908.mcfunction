# 4 instructions, from pc 6908 to 6920
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sltiu x15, x11, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
# sltiu x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
# or x15, x5, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6924
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 6944
return 1
