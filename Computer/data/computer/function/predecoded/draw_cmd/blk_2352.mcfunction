# 2 instructions, from pc 2352 to 2356
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x5, x10, 0
data modify storage computer:cpu x5 set from storage computer:cpu x10
# jal x0, -884
data modify storage computer:cpu pc set value 1472
return 1
