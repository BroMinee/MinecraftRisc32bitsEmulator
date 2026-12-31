# 7 instructions, from pc 1616 to 1640
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x14, x0, 255
data modify storage computer:cpu x14 set value 255
# addi x13, x14, 0
data modify storage computer:cpu x13 set from storage computer:cpu x14
# addi x12, x0, 82
data modify storage computer:cpu x12 set value 82
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x11, x0, 33
data modify storage computer:cpu x11 set value 33
# addi x10, x0, 29
data modify storage computer:cpu x10 set value 29
# jal x1, 412
data modify storage computer:cpu x1 set value 1644
data modify storage computer:cpu pc set value 2052
return 1
