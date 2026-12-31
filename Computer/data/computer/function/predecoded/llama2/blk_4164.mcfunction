# 2 instructions, from pc 4164 to 4168
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x23, x9, 0
data modify storage computer:cpu x23 set from storage computer:cpu x9
# jal x0, -3096
data modify storage computer:cpu pc set value 1072
return 1
