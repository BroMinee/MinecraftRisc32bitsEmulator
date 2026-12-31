# 2 instructions, from pc 5512 to 5516
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x21, x0, 1
data modify storage computer:cpu x21 set value 1
# jal x0, -380
data modify storage computer:cpu pc set value 5136
return 1
