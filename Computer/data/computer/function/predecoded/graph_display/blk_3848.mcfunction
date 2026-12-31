# 2 instructions, from pc 3848 to 3852
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fmv.w.x f14, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# jal x0, -2220
data modify storage computer:cpu pc set value 1632
return 1
