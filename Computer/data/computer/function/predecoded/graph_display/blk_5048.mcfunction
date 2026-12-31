# 7 instructions, from pc 5048 to 5072
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x30, 12288
data modify storage computer:cpu x30 set value 12288
# addi x30, x30, -1108
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value -1108
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# add x30, x30, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x30 set from storage computer:alu result
# lbu x5, -1(x30)
data modify storage computer:cpu pc set value 5060
data modify storage computer:alu a set from storage computer:cpu x30
data modify storage computer:alu b set value -1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x30, x0, 254
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 254
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x23, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# beq x5, x30, 480
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 5076
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5552
return 1
