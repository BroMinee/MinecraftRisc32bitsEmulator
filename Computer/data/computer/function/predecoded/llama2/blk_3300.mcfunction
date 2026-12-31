# 2 instructions, from pc 3300 to 3304
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x0, 60
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 60
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# bne x15, x14, 488
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3308
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 3792
return 1
