# 3 instructions, from pc 10836 to 10844
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fmv.w.x f14, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fle.s x15, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fle.s
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x15, x0, 160
execute store result score _rs1 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 10848
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 11004
return 1
