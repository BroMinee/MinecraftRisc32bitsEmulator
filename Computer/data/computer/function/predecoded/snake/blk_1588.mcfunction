# 7 instructions, from pc 1588 to 1612
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 240
data modify storage computer:cpu x14 set value 240
# addi x13, x0, 255
data modify storage computer:cpu x13 set value 255
# addi x12, x0, 69
data modify storage computer:cpu x12 set value 69
# addi x11, x0, 33
data modify storage computer:cpu x11 set value 33
# addi x10, x0, 22
data modify storage computer:cpu x10 set value 22
# jal x1, 440
data modify storage computer:cpu x1 set value 1616
data modify storage computer:cpu pc set value 2052
return 1
