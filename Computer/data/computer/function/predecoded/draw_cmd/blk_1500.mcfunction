# 2 instructions, from pc 1500 to 1504
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x13, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# blt x13, x23, 808
execute store result score _rs1 alu run data get storage computer:cpu x13
execute store result score _rs2 alu run data get storage computer:cpu x23
data modify storage computer:cpu pc set value 1508
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2312
return 1
