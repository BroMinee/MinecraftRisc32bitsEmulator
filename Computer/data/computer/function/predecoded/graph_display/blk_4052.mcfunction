# 2 instructions, from pc 4052 to 4056
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lui x27, 8192
data modify storage computer:cpu x27 set value 8192
# jal x0, -1008
data modify storage computer:cpu pc set value 3048
return 1
