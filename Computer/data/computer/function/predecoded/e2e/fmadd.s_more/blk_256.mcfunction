# 2 instructions, from pc 256 to 260
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# fmv.w.x f2, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fmadd f20, f0, f1, f2
data modify storage computer:cpu pc set value 260
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
data modify storage computer:cpu pc set value 264
return 1
