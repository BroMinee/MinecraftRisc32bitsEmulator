# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x1, x0, 0
data modify storage computer:cpu x1 set value 0
# addi x2, x0, 0
data modify storage computer:cpu x2 set value 0
# addi x3, x0, 4
data modify storage computer:cpu x3 set value 4
# bge x1, x2, 8
execute store result score _rs1 alu run data get storage computer:cpu x1
execute store result score _rs2 alu run data get storage computer:cpu x2
data modify storage computer:cpu pc set value 16
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 20
return 1
