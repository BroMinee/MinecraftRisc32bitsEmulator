# 7 instructions, from pc 252 to 276
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x10, x9, 0
data modify storage computer:cpu x10 set from storage computer:cpu x9
# addi x11, x18, 0
data modify storage computer:cpu x11 set from storage computer:cpu x18
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# jal x1, 736
data modify storage computer:cpu x1 set value 280
data modify storage computer:cpu pc set value 1012
return 1
