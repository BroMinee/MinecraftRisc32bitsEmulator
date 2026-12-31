# 3 instructions, from pc 4452 to 4460
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x9, x0, 0
data modify storage computer:cpu x9 set value 0
# jal x0, -1032
data modify storage computer:cpu pc set value 3428
return 1
