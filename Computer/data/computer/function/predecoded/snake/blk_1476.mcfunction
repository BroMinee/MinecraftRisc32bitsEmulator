# 7 instructions, from pc 1476 to 1500
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 120
data modify storage computer:cpu x14 set value 120
# addi x13, x0, 255
data modify storage computer:cpu x13 set value 255
# addi x12, x0, 77
data modify storage computer:cpu x12 set value 77
# addi x11, x0, 25
data modify storage computer:cpu x11 set value 25
# addi x10, x0, 22
data modify storage computer:cpu x10 set value 22
# jal x1, 552
data modify storage computer:cpu x1 set value 1504
data modify storage computer:cpu pc set value 2052
return 1
