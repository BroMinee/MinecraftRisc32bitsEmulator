# 5 instructions, from pc 8032 to 8048
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 0
data modify storage computer:cpu x12 set value 0
# addi x11, x0, 2
data modify storage computer:cpu x11 set value 2
# addi x10, x0, 8
data modify storage computer:cpu x10 set value 8
# jal x1, -684
data modify storage computer:cpu x1 set value 8052
data modify storage computer:cpu pc set value 7364
return 1
