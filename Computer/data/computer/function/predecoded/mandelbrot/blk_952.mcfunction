# 4 instructions, from pc 952 to 964
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 192
data modify storage computer:cpu x23 set value 192
# addi x27, x0, 96
data modify storage computer:cpu x27 set value 96
# addi x26, x0, 48
data modify storage computer:cpu x26 set value 48
# jal x0, -288
data modify storage computer:cpu pc set value 676
return 1
