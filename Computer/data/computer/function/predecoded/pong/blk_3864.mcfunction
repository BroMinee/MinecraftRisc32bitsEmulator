# 4 instructions, from pc 3864 to 3876
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# sltiu x27, x15, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x27 set from storage computer:alu result
# sltiu x27, x27, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x27 set from storage computer:alu result
# or x27, x18, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/or
data modify storage computer:cpu x27 set from storage computer:alu result
# bne x27, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x27
data modify storage computer:cpu pc set value 3880
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3900
return 1
