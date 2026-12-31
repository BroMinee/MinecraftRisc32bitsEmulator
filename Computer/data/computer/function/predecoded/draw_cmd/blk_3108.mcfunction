# 16 instructions, from pc 3108 to 3168
execute unless score _n_cycles Time matches 16.. run return fail
scoreboard players remove _n_cycles Time 16
scoreboard players add cycle stats 16
scoreboard players add pc_predecoded_hit alu 16
# lw x15, 32(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x29, x22, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# lw x22, 16(x2)
data modify storage computer:cpu pc set value 3116
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# add x25, x25, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x25 set from storage computer:alu result
# lw x15, 60(x2)
data modify storage computer:cpu pc set value 3124
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 60
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x23, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x23, 20(x2)
data modify storage computer:cpu pc set value 3132
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
# add x22, x22, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x22 set from storage computer:alu result
# lw x15, 56(x2)
data modify storage computer:cpu pc set value 3140
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 56
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x28, x21, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x21, x8, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x8, 24(x2)
data modify storage computer:cpu pc set value 3152
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# add x23, x23, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x23 set from storage computer:alu result
# lw x15, 28(x2)
data modify storage computer:cpu pc set value 3160
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x8, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# bne x8, x15, -368
execute store result score _rs1 alu run data get storage computer:cpu x8
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3172
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2800
return 1
