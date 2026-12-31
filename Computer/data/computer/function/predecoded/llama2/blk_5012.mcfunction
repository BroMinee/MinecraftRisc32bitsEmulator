# 10 instructions, from pc 5012 to 5048
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# fadd.s f15, f15, f0
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f11, f0
data modify storage computer:cpu pc set value 5016
data modify storage computer:cpu rs1_val set from storage computer:cpu f11
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fdiv.s f14, f14, f4
data modify storage computer:cpu pc set value 5020
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f4
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fadd.s f15, f15, f13
data modify storage computer:cpu pc set value 5024
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f12, f13
data modify storage computer:cpu pc set value 5028
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fadd.s f15, f15, f13
data modify storage computer:cpu pc set value 5032
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f10, f10, f13
data modify storage computer:cpu pc set value 5036
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# fadd.s f15, f15, f10
data modify storage computer:cpu pc set value 5040
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/fadd.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmadd f10, f14, f10, f15
data modify storage computer:cpu pc set value 5044
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
data modify storage computer:cpu rs3_val set from storage computer:cpu f15
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 5048
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
