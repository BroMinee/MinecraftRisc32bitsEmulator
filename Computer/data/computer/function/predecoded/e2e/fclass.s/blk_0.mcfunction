# 9 instructions, from pc 0 to 32
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lui x1, -1082130432
data modify storage computer:cpu x1 set value -1082130432
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fclass.s x11, f0
data modify storage computer:cpu pc set value 8
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fclass.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fclass.s x14, f0
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fclass.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x1, 1065353216
data modify storage computer:cpu x1 set value 1065353216
# fmv.w.x f0, x1
data modify storage computer:cpu pc set value 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f0 set from storage computer:alu result
# fclass.s x16, f0
data modify storage computer:cpu pc set value 32
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
function computer:instruction/fclass.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 36
return 1
