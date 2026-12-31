# 7 instructions, from pc 2968 to 2992
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# fmul.s f30, f30, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fadd.s f15, f15, f31
data modify storage computer:cpu pc set value 2972
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f14, f14, f30
data modify storage computer:cpu pc set value 2976
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fadd.s f15, f15, f30
data modify storage computer:cpu pc set value 2980
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fadd.s f15, f15, f14
data modify storage computer:cpu pc set value 2984
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f14, f14, f29, f15
data modify storage computer:cpu pc set value 2988
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f29
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# jal x0, -280
data modify storage computer:cpu pc set value 2712
return 1
