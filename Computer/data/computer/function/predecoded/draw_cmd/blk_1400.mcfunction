# 2 instructions, from pc 1400 to 1404
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x0, 63
data modify storage computer:cpu x30 set value 63
# bge x30, x11, 8
execute store result score _rs1 alu run data get storage computer:cpu x30
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1408
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1412
return 1
