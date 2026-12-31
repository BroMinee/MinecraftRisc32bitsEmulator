# 3 instructions, from pc 3320 to 3328
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x14, 2(x11)
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 120
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 120
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x14, x15, 556
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 3332
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3884
return 1
