# 3 instructions, from pc 1300 to 1308
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# addi x21, x0, 0
data modify storage computer:cpu x21 set value 0
# jal x0, -92
data modify storage computer:cpu pc set value 1216
return 1
