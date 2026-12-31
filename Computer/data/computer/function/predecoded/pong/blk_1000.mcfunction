# 4 instructions, from pc 1000 to 1012
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x14, x15, 0
data modify storage computer:cpu x14 set from storage computer:cpu x15
# addi x13, x15, 0
data modify storage computer:cpu x13 set from storage computer:cpu x15
# addi x12, x15, 0
data modify storage computer:cpu x12 set from storage computer:cpu x15
# jal x1, 1912
data modify storage computer:cpu x1 set value 1016
data modify storage computer:cpu pc set value 2924
return 1
