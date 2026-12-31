# 2 instructions, from pc 6464 to 6468
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# lui x15, 12288
data modify storage computer:cpu x15 set value 12288
# jal x0, -44
data modify storage computer:cpu pc set value 6424
return 1
