# 2 instructions, from pc 16 to 20
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# addi x2, x2, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# bne x1, x2, -4
execute store result score _rs1 alu run data get storage computer:cpu x1
execute store result score _rs2 alu run data get storage computer:cpu x2
data modify storage computer:cpu pc set value 24
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 16
return 1
