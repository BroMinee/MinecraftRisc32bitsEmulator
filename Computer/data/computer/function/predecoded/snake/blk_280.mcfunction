# 7 instructions, from pc 280 to 304
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 130
data modify storage computer:cpu x14 set value 130
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# addi x11, x0, 32
data modify storage computer:cpu x11 set value 32
# addi x10, x0, 31
data modify storage computer:cpu x10 set value 31
# jal x1, 1684
data modify storage computer:cpu x1 set value 308
data modify storage computer:cpu pc set value 1988
return 1
