# 3 instructions, from pc 4920 to 4928
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x0, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 44
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x8, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# beq x5, x14, 460
execute store result score _rs1 alu run data get storage computer:cpu x5
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 4932
execute if score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5388
return 1
