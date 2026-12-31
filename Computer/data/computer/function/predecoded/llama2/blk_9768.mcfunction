# 4 instructions, from pc 9768 to 9780
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lbu x14, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x10, x10, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x11, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# beq x14, x15, -20
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 9784
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 9760
return 1
