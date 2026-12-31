# 3 instructions, from pc 4684 to 4692
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# flt.s x15, f14, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
# fmv.w.x f15, x0
data modify storage computer:cpu pc set value 4688
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# bne x15, x0, 108
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 4696
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4800
return 1
