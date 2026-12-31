# 4 instructions, from pc 968 to 980
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 224
data modify storage computer:cpu x23 set value 224
# addi x27, x0, 112
data modify storage computer:cpu x27 set value 112
# addi x26, x0, 56
data modify storage computer:cpu x26 set value 56
# jal x0, -304
data modify storage computer:cpu pc set value 676
return 1
