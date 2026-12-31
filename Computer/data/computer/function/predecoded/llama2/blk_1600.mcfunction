# 21 instructions, from pc 1600 to 1680
execute unless score _n_cycles Time matches 21.. run return fail
scoreboard players remove _n_cycles Time 21
scoreboard players add cycle stats 21
scoreboard players add pc_predecoded_hit alu 21
# lw x12, 224(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 224
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x21, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x14, 228(x2)
data modify storage computer:cpu pc set value 1608
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 228
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# add x11, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# flw f15, 0(x11)
data modify storage computer:cpu pc set value 1616
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# add x10, x12, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
# slt x13, x9, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/slt
data modify storage computer:cpu x13 set from storage computer:alu result
# fmul.s f13, f10, f15
data modify storage computer:cpu pc set value 1628
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmul.s f14, f23, f15
data modify storage computer:cpu pc set value 1632
data modify storage computer:cpu rs1_val set from storage computer:cpu f23
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# flw f15, 0(x10)
data modify storage computer:cpu pc set value 1636
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x13, x13, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# add x15, x14, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# fmsub f13, f23, f15, f13
data modify storage computer:cpu pc set value 1648
data modify storage computer:cpu rs1_val set from storage computer:cpu f23
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f13
function computer:instruction/fmsub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f13 set from storage computer:alu result
# fmadd f15, f10, f15, f14
data modify storage computer:cpu pc set value 1652
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
data modify storage computer:cpu rs3_val set from storage computer:cpu f14
function computer:instruction/fmadd
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# add x14, x14, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x9, x9, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x21, x21, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# fsw f13, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1672,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1672,rest:3}
# fsw f15, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1676,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1676,rest:2}
# addi x11, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# bne x13, x11, 36
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 1684
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1716
return 1
