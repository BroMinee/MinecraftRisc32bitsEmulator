# 3 instructions, from pc 664 to 672
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x23, x0, 255
data modify storage computer:cpu x23 set value 255
# addi x27, x0, 144
data modify storage computer:cpu x27 set value 144
# addi x26, x0, 72
data modify storage computer:cpu x26 set value 72
data modify storage computer:cpu pc set value 676
return 1
