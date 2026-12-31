# 2 instructions, from pc 912 to 916
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x16, x0, 63
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 63
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# blt x16, x15, 708
execute store result score _rs1 alu run data get storage computer:cpu x16
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 920
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1624
return 1
