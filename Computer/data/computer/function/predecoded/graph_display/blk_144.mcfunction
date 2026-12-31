# 2 instructions, from pc 144 to 148
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x8, x0, 0
data modify storage computer:cpu x8 set value 0
# addi x9, x0, 64
data modify storage computer:cpu x9 set value 64
data modify storage computer:cpu pc set value 152
return 1
