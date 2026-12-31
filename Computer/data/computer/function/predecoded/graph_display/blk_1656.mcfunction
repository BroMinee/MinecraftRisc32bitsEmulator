# 3 instructions, from pc 1656 to 1664
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# fmv.w.x f29, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# feq.s x29, f15, f29
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
function computer:instruction/feq.s
data modify storage computer:cpu x29 set from storage computer:alu result
# bne x29, x0, 2184
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 1668
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3848
return 1
