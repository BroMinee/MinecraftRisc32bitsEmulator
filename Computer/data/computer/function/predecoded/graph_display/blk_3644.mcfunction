# 3 instructions, from pc 3644 to 3652
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x21, x0, 63
data modify storage computer:cpu x21 set value 63
# addi x11, x21, 0
data modify storage computer:cpu x11 set from storage computer:cpu x21
# jal x0, -2436
data modify storage computer:cpu pc set value 1216
return 1
