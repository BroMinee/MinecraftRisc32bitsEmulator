# 2 instructions, from pc 11772 to 11776
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# jal x0, -112
data modify storage computer:cpu pc set value 11664
return 1
