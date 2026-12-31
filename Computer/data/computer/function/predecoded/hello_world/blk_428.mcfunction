# 3 instructions, from pc 428 to 436
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x30, x30, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x14, x28, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# blt x18, x30, -40
execute store result score _rs1 alu run data get storage computer:cpu x18
execute store result score _rs2 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 440
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 396
return 1
