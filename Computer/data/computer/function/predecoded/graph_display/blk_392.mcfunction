# 2 instructions, from pc 392 to 396
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x14, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# beq x30, x0, 3868
execute store result score _rs1 alu run data get storage computer:cpu x30
data modify storage computer:cpu pc set value 400
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4264
return 1
