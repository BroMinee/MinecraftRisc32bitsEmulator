# 4 instructions, from pc 3820 to 3832
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x12, x18, 0
data modify storage computer:cpu x12 set from storage computer:cpu x18
# addi x10, x8, 0
data modify storage computer:cpu x10 set from storage computer:cpu x8
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# jal x1, 8144
data modify storage computer:cpu x1 set value 3836
data modify storage computer:cpu pc set value 11976
return 1
