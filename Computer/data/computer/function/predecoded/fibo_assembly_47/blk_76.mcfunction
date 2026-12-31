# 5 instructions, from pc 76 to 92
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x4, x0, 1
data modify storage computer:cpu x4 set value 1
# add x10, x4, x0
data modify storage computer:cpu x10 set from storage computer:cpu x4
# addi x17, x0, 1
data modify storage computer:cpu x17 set value 1
# addi x17, x0, 5
data modify storage computer:cpu x17 set value 5
# addi x17, x0, 10
data modify storage computer:cpu x17 set value 10
data modify storage computer:cpu pc set value 96
return 1
