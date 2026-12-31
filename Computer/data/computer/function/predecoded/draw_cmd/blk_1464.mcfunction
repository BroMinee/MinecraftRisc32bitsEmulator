# 2 instructions, from pc 1464 to 1468
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x5, x13, 0
data modify storage computer:cpu x5 set from storage computer:cpu x13
# blt x10, x13, 884
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 1472
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2352
return 1
