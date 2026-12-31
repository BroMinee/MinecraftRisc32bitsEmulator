# 4 instructions, from pc 812 to 824
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lh x10, -1086(x19)
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x15, x0, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lh x11, -1088(x18)
data modify storage computer:cpu pc set value 820
data modify storage computer:alu a set from storage computer:cpu x18
data modify storage computer:alu b set value -1088
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# beq x10, x15, 544
execute store result score _rs1 alu run data get storage computer:cpu x10
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 828
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1368
return 1
