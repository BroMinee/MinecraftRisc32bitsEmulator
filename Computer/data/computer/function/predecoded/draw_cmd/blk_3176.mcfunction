# 4 instructions, from pc 3176 to 3188
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# slti x15, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/slti
data modify storage computer:cpu x15 set from storage computer:alu result
# slti x14, x9, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 1
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
# and x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x15, x0, -1056
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3192
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2132
return 1
