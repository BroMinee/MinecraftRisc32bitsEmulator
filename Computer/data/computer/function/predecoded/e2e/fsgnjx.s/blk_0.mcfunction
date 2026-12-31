# 23 instructions, from pc 0 to 88
execute unless score _n_cycles Time matches 23.. run return fail
scoreboard players remove _n_cycles Time 23
scoreboard players add cycle stats 23
scoreboard players add pc_predecoded_hit alu 23
# lui x1, 1077936128
data modify storage computer:cpu x1 set value 1077936128
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsgnjx.s f31, f0, f1
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fsgnjx.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# lui x1, 1077936128
data modify storage computer:cpu x1 set value 1077936128
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -1082130432
data modify storage computer:cpu x2 set value -1082130432
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsgnjx.s f30, f0, f1
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fsgnjx.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# lui x1, -1069547520
data modify storage computer:cpu x1 set value -1069547520
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, 1065353216
data modify storage computer:cpu x2 set value 1065353216
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 52
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsgnjx.s f29, f0, f1
data modify storage computer:cpu pc set value 56
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fsgnjx.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# lui x1, -1069547520
data modify storage computer:cpu x1 set value -1069547520
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# lui x2, -1082130432
data modify storage computer:cpu x2 set value -1082130432
# fmv.w.x f1, x2
data modify storage computer:cpu pc set value 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
# fsgnjx.s f28, f0, f1
data modify storage computer:cpu pc set value 76
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/fsgnjx.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f28 set from storage computer:alu result
# lui x1, -1037565952
data modify storage computer:cpu x1 set value -1037565952
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 84
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fsgnjx.s f27, f0, f0
data modify storage computer:cpu pc set value 88
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fsgnjx.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f27 set from storage computer:alu result
data modify storage computer:cpu pc set value 92
return 1
