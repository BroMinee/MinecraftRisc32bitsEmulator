# 2 instructions, from pc 2368 to 2372
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x13, x6, 0
data modify storage computer:cpu x13 set from storage computer:cpu x6
# bge x30, x13, -908
execute store result score _rs1 alu run data get storage computer:cpu x30
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 2376
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1464
return 1
