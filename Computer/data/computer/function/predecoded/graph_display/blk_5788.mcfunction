# 3 instructions, from pc 5788 to 5796
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x11, -1(x17)
data modify storage computer:alu a set from storage computer:cpu x17
data modify storage computer:alu b set value -1
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x17, x17, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# beq x11, x31, 120
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x31
data modify storage computer:cpu pc set value 5800
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5916
return 1
