# 8 instructions, from pc 3816 to 3844
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# fdiv.s f30, f29, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# fadd.s f15, f15, f18
data modify storage computer:cpu pc set value 3820
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f8, f8, f18
data modify storage computer:cpu pc set value 3824
data modify storage computer:cpu rs1_val set from storage computer:cpu f8
data modify storage computer:cpu rs2_val set from storage computer:cpu f18
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fdiv.s f14, f29, f14
data modify storage computer:cpu pc set value 3828
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fadd.s f15, f15, f8
data modify storage computer:cpu pc set value 3832
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f31, f31, f8
data modify storage computer:cpu pc set value 3836
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# fdiv.s f29, f29, f9
data modify storage computer:cpu pc set value 3840
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f9
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# jal x0, -876
data modify storage computer:cpu pc set value 2968
return 1
