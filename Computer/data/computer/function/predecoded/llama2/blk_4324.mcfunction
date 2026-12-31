# 4 instructions, from pc 4324 to 4336
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmv.w.x f15, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fsgnj.s f14, f10, f10
data modify storage computer:cpu pc set value 4328
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fle.s x15, f10, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4340
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4400
return 1
