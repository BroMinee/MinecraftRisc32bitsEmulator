# 2 instructions, from pc 5952 to 5956
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x10, x13, 0
data modify storage computer:cpu x10 set from storage computer:cpu x13
# addi x30, x0, 1
data modify storage computer:cpu x30 set value 1
data modify storage computer:cpu pc set value 5960
return 1
