# 8 instructions, from pc 308 to 336
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x11, x0, 32
data modify storage computer:cpu x11 set value 32
# addi x10, x11, 0
data modify storage computer:cpu x10 set from storage computer:cpu x11
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 200
data modify storage computer:cpu x14 set value 200
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# lui x26, 268304384
data modify storage computer:cpu x26 set value 268304384
# jal x1, 1652
data modify storage computer:cpu x1 set value 340
data modify storage computer:cpu pc set value 1988
return 1
