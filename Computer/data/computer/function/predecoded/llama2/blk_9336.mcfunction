# 2 instructions, from pc 9336 to 9340
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 9
data modify storage computer:cpu x14 set value 9
# bge x14, x30, 760
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 9344
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 10100
return 1
