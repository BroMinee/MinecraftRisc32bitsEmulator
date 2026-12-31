# 9 instructions, from pc 416 to 448
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# fsub.s f12, f12, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fadd.s f13, f13, f13
data modify storage computer:cpu pc set value 420
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fadd.s f12, f12, f14
data modify storage computer:cpu pc set value 424
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# fmadd f15, f15, f13, f26
data modify storage computer:cpu pc set value 428
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
data modify storage computer:cpu rs3_val set from storage computer:cpu f26
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f12, f12
data modify storage computer:cpu pc set value 432
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f12
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmul.s f11, f15, f15
data modify storage computer:cpu pc set value 436
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f11 set from storage computer:alu result
# fadd.s f10, f13, f11
data modify storage computer:cpu pc set value 440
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
# bne x15, x0, 456
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 452
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 904
return 1
