# 8 instructions, from pc 256 to 284
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fnmadd f21, f0, f1, f2
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fnmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f21 set from storage computer:alu result
# lui x1, 1082130432
data modify storage computer:cpu x1 set value 1082130432
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 264
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1077936128
data modify storage computer:cpu x2 set value 1077936128
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 272
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# lui x1, -1051721728
data modify storage computer:cpu x1 set value -1051721728
# fmv.w.x f2, x1
data modify storage computer:cpu pc set value 280
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
# fnmadd f20, f0, f1, f2
data modify storage computer:cpu pc set value 284
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
data modify storage computer:cpu rs3_val set from storage computer:cpu f2
function computer:instruction/fnmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f20 set from storage computer:alu result
data modify storage computer:cpu pc set value 288
return 1
