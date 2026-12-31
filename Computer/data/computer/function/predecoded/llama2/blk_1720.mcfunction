# 4 instructions, from pc 1720 to 1732
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# lw x14, 140(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 140
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x26, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# bge x0, x14, 528
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1736
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2260
return 1
