# 7 instructions, from pc 1504 to 1528
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 180
data modify storage computer:cpu x14 set value 180
# addi x13, x0, 255
data modify storage computer:cpu x13 set value 255
# addi x12, x0, 69
data modify storage computer:cpu x12 set value 69
# addi x11, x0, 25
data modify storage computer:cpu x11 set value 25
# addi x10, x0, 29
data modify storage computer:cpu x10 set value 29
# jal x1, 524
data modify storage computer:cpu x1 set value 1532
data modify storage computer:cpu pc set value 2052
return 1
