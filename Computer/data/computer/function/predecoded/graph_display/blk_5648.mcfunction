# 2 instructions, from pc 5648 to 5652
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x21, x0, 2
data modify storage computer:cpu x21 set value 2
# jal x0, -516
data modify storage computer:cpu pc set value 5136
return 1
