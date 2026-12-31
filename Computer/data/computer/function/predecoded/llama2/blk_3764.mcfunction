# 3 instructions, from pc 3764 to 3772
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x13, 5(x11)
data modify storage computer:alu a set from storage computer:cpu x11
data modify storage computer:alu b set value 5
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x0, 62
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 62
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x13, x14, 112
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3776
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3884
return 1
