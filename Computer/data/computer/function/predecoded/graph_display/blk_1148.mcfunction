# 11 instructions, from pc 1148 to 1188
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f14, 1520(x15)
data modify storage computer:cpu pc set value 1152
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1520
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f18, 1444(x23)
data modify storage computer:cpu pc set value 1156
data modify storage computer:alu a set from storage computer:cpu x23
data modify storage computer:alu b set value 1444
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f18 set from storage computer:alu result
# addi x20, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# fnmsub f8, f15, f14, f11
data modify storage computer:cpu pc set value 1164
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f11
function computer:instruction/fnmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
# fmadd f19, f15, f14, f12
data modify storage computer:cpu pc set value 1168
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
data modify storage computer:cpu rs3_val set from storage computer:cpu f12
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f19 set from storage computer:alu result
# addi x21, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x23, x0, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 64
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# fsub.s f9, f19, f8
data modify storage computer:cpu pc set value 1184
data modify storage computer:cpu rs1_val set from storage computer:cpu f19
data modify storage computer:cpu rs2_val set from storage computer:cpu f8
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f9 set from storage computer:alu result
# jal x0, 68
data modify storage computer:cpu pc set value 1256
return 1
