# 2 instructions, from pc 608 to 612
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x13, x0, 55
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 55
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# blt x13, x8, 964
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x8
data modify storage computer:cpu pc set value 616
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1576
return 1
