# 2 instructions, from pc 1348 to 1352
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x27, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# bge x7, x12, 8
execute store result score _rs1 alu run data get storage computer:cpu x7
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 1356
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1360
return 1
