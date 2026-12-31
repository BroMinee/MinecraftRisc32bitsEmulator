# 7 instructions, from pc 756 to 780
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lhu x11, -1084(x20)
data modify storage computer:alu a set from storage computer:cpu x20
data modify storage computer:alu b set value -1084
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x13, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x13, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x0, 180
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 180
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x0, 61
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 61
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 2144
data modify storage computer:cpu x1 set value 784
data modify storage computer:cpu pc set value 2924
return 1
