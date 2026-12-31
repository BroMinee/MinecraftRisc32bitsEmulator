# 2 instructions, from pc 3212 to 3216
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# bge x15, x18, 1084
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x18
data modify storage computer:cpu pc set value 3220
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4300
return 1
