# 2 instructions, from pc 6156 to 6160
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 31
data modify storage computer:cpu x15 set value 31
# blt x15, x13, -992
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 6164
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 5168
return 1
