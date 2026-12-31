# 4 instructions, from pc 1712 to 1724
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmv.w.x f31, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fle.s x29, f15, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fle.s
data modify storage computer:cpu x29 set from storage computer:alu result
# fsgnj.s f29, f31, f31
data modify storage computer:cpu pc set value 1720
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# bne x29, x0, 88
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1728
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 1812
return 1
