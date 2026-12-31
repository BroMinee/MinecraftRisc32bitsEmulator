# 4 instructions, from pc 1464 to 1476
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmv.w.x f30, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fle.s x11, f15, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fle.s
data modify storage computer:cpu x11 set from storage computer:alu result
# fsgnj.s f14, f30, f30
data modify storage computer:cpu pc set value 1472
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# bne x11, x0, 96
execute store result score _rs1 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1480
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1572
return 1
