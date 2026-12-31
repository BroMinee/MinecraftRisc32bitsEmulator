# 2 instructions, from pc 5616 to 5620
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x0, 2
data modify storage computer:cpu x30 set value 2
# jal x0, -96
data modify storage computer:cpu pc set value 5524
return 1
