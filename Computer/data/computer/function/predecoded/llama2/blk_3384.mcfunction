# 2 instructions, from pc 3384 to 3388
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x24, x9, 0
data modify storage computer:cpu x24 set from storage computer:cpu x9
# jal x0, -2296
data modify storage computer:cpu pc set value 1092
return 1
