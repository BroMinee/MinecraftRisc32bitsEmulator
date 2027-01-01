# 2 instructions, from pc 4700 to 4704
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x9, x23, 0
data modify storage computer:cpu x9 set from storage computer:cpu x23
# jal x0, -1364
data modify storage computer:cpu pc set value 3340
return 1
