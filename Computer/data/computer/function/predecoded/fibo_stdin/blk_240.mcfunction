# 3 instructions, from pc 240 to 248
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x10, x15, 0
data modify storage computer:cpu x10 set from storage computer:cpu x15
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x15, x0, 2
data modify storage computer:cpu x15 set value 2
data modify storage computer:cpu pc set value 252
return 1
