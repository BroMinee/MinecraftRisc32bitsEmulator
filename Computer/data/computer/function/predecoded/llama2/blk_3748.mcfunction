# 2 instructions, from pc 3748 to 3752
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fcvt.s.w f9, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f9 set from storage computer:alu result
# jal x0, -2008
data modify storage computer:cpu pc set value 1744
return 1
