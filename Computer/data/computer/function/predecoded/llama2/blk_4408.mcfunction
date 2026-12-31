# 2 instructions, from pc 4408 to 4412
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# jal x0, -44
data modify storage computer:cpu pc set value 4368
return 1
