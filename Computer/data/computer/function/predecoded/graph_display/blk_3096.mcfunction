# 8 instructions, from pc 3096 to 3124
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# flw f31, 1508(x25)
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value 1508
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f31 set from storage computer:alu result
# flw f15, 1408(x27)
data modify storage computer:cpu pc set value 3100
data modify storage computer:alu a set from storage computer:cpu x27
data modify storage computer:alu b set value 1408
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f14, 1428(x30)
data modify storage computer:cpu pc set value 3104
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value 1428
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# fmadd f30, f29, f31, f30
data modify storage computer:cpu pc set value 3108
data modify storage computer:cpu rs1_val set from storage computer:cpu f29
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
data modify storage computer:cpu rs3_val set from storage computer:cpu f30
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
# addi x29, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# fsgnj.s f29, f14, f14
data modify storage computer:cpu pc set value 3116
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fsgnj.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x31, x0, 21
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 21
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# fmul.s f30, f30, f15
data modify storage computer:cpu pc set value 3124
data modify storage computer:cpu rs1_val set from storage computer:cpu f30
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3128
return 1
