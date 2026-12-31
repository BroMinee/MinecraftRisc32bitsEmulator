# 6 instructions, from pc 4896 to 4916
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# add x8, x14, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x14, x14, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# add x9, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x9 set from storage computer:alu result
# lbu x8, 0(x8)
data modify storage computer:cpu pc set value 4908
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# lbu x9, -1(x9)
data modify storage computer:cpu pc set value 4912
data modify storage computer:alu a set from storage computer:cpu x9
data modify storage computer:alu b set value -1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# beq x9, x8, -24
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 4920
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4892
return 1
