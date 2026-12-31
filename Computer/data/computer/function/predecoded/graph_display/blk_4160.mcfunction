# 4 instructions, from pc 4160 to 4172
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x24, x19, 0
data modify storage computer:cpu x24 set from storage computer:cpu x19
# addi x19, x21, 0
data modify storage computer:cpu x19 set from storage computer:cpu x21
# addi x21, x24, 0
data modify storage computer:cpu x21 set from storage computer:cpu x24
# jal x0, -948
data modify storage computer:cpu pc set value 3224
return 1
