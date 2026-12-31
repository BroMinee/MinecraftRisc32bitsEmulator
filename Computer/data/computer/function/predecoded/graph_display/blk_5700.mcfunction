# 2 instructions, from pc 5700 to 5704
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x17, x0, 5
data modify storage computer:cpu x17 set value 5
# jal x0, -716
data modify storage computer:cpu pc set value 4988
return 1
