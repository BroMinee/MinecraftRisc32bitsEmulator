# 2 instructions, from pc 2252 to 2256
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x19, x19, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# blt x25, x19, -60
execute store result score _rs1 alu run data get storage computer:cpu x25
execute store result score _rs2 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 2260
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2196
return 1
