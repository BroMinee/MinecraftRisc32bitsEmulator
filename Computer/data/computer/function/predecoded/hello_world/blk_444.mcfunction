# 3 instructions, from pc 444 to 452
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x15, 0(x28)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x28, x14, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# beq x15, x7, -24
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x7
data modify storage computer:cpu pc set value 456
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 428
return 1
