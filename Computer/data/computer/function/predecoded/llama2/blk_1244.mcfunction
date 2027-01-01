# 2 instructions, from pc 1244 to 1248
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fcvt.s.w f10, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f10 set from storage computer:alu result
# jal x1, 8436
data modify storage computer:cpu x1 set value 1252
data modify storage computer:cpu pc set value 9684
return 1
