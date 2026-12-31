# 4 instructions, from pc 984 to 996
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 255
data modify storage computer:cpu x23 set value 255
# addi x27, x0, 128
data modify storage computer:cpu x27 set value 128
# addi x26, x0, 64
data modify storage computer:cpu x26 set value 64
# jal x0, -320
data modify storage computer:cpu pc set value 676
return 1
