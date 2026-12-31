# 2 instructions, from pc 688 to 692
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x13, x6, 0
data modify storage computer:cpu x13 set from storage computer:cpu x6
# jal x0, -168
data modify storage computer:cpu pc set value 524
return 1
