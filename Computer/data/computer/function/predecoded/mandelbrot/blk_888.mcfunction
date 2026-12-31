# 4 instructions, from pc 888 to 900
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x23, x0, 64
data modify storage computer:cpu x23 set value 64
# addi x27, x0, 32
data modify storage computer:cpu x27 set value 32
# addi x26, x0, 16
data modify storage computer:cpu x26 set value 16
# jal x0, -224
data modify storage computer:cpu pc set value 676
return 1
