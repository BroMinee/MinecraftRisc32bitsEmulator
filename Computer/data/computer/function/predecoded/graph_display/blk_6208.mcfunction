# 3 instructions, from pc 6208 to 6216
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x14, -2(x10)
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value -2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x10, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# beq x14, x15, -8
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 6220
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 6208
return 1
