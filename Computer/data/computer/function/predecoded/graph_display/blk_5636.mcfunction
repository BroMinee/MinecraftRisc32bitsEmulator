# 2 instructions, from pc 5636 to 5640
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x30, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# bne x17, x24, -92
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x24
data modify storage computer:cpu pc set value 5644
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 5548
return 1
