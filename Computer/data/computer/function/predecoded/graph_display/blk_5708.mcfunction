# 2 instructions, from pc 5708 to 5712
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x17, x0, 6
data modify storage computer:cpu x17 set value 6
# jal x0, -724
data modify storage computer:cpu pc set value 4988
return 1
