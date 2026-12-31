# 9 instructions, from pc 596 to 628
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x16, 20(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x15, 16(x2)
data modify storage computer:cpu pc set value 600
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 16
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x8, x8, 352
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 352
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x12, x18, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x8, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x9, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x13, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x11, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# jal x1, 624
data modify storage computer:cpu x1 set value 632
data modify storage computer:cpu pc set value 1252
return 1
