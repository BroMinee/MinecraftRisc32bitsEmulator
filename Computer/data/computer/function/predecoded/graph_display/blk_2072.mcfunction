# 4 instructions, from pc 2072 to 2084
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fmul.s f15, f15, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f14, f14, f30
data modify storage computer:cpu pc set value 2076
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flt.s x29, f29, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
# bne x29, x0, -12
execute store result score _rs1 alu run data get storage computer:cpu x29
data modify storage computer:cpu pc set value 2088
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 2072
return 1
