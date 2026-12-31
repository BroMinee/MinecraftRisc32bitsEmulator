# 3 instructions, from pc 5208 to 5216
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# lbu x31, 2(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x17, x0, 110
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 110
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# bne x31, x17, -568
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 5220
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 4648
return 1
