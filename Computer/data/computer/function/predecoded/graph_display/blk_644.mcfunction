# 23 instructions, from pc 644 to 732
execute unless score _n_cycles Time matches 23.. run return fail
scoreboard players remove _n_cycles Time 23
scoreboard players add cycle stats 23
scoreboard players add pc_predecoded_hit alu 23
# fcvt.s.w f13, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f13 set from storage computer:alu result
# flw f14, 1444(x23)
data modify storage computer:cpu pc set value 648
data modify storage computer:alu a set from storage computer:cpu x23
data modify storage computer:alu b set value 1444
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f15, 1404(x8)
data modify storage computer:cpu pc set value 652
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 1404
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fmul.s f13, f13, f0
data modify storage computer:cpu pc set value 656
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f0
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmv.w.x f10, x0
data modify storage computer:cpu pc set value 660
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
function computer:instruction/fmv.w.x
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x28, 8192
data modify storage computer:cpu x28 set value 8192
# lui x10, 8192
data modify storage computer:cpu x10 set value 8192
# lui x6, 8192
data modify storage computer:cpu x6 set value 8192
# fdiv.s f13, f13, f14
data modify storage computer:cpu pc set value 676
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fdiv.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# addi x21, x5, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x28, x28, 1384
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 1384
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x10, x10, 1292
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1292
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x6, x6, 1360
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 1360
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x13, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x19, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x0, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x9, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x22, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x7, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x20, x29, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# addi x5, x11, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# fsub.s f13, f13, f15
data modify storage computer:cpu pc set value 732
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fsub.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
data modify storage computer:cpu pc set value 736
return 1
