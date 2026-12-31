# 3 instructions, from pc 2188 to 2196
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lw x15, 140(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 140
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x9, x9, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# bge x9, x15, 36
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 2200
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2232
return 1
