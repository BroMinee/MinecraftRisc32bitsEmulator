# 2 instructions, from pc 4332 to 4336
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fcvt.s.w f10, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 2044
data modify storage computer:cpu x1 set value 4340
data modify storage computer:cpu pc set value 6380
return 1
