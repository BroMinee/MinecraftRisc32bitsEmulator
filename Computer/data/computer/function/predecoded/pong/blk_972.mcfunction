# 2 instructions, from pc 972 to 976
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 62
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 62
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# blt x14, x12, 700
execute store result score _rs1 alu run data get storage computer:cpu x14
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 980
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1676
return 1
