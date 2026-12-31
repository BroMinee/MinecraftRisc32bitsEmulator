# 8 instructions, from pc 348 to 376
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fmv.w.x f15, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f12, f14, f15
data modify storage computer:cpu pc set value 352
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fadd.s f15, f26, f15
data modify storage computer:cpu pc set value 356
data modify storage computer:cpu rs1_val set from storage computer:cpu f26
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f12, f12
data modify storage computer:cpu pc set value 360
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f12
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmul.s f11, f15, f15
data modify storage computer:cpu pc set value 364
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fadd.s f10, f13, f11
data modify storage computer:cpu pc set value 368
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# flt.s x15, f8, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 496
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 380
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 872
return 1
