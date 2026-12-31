# 3 instructions, from pc 3860 to 3868
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x24, x21, 0
data modify storage computer:cpu x24 set from storage computer:cpu x21
# addi x21, x19, 0
data modify storage computer:cpu x21 set from storage computer:cpu x19
# jal x0, -644
data modify storage computer:cpu pc set value 3224
return 1
