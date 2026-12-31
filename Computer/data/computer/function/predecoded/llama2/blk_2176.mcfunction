# 3 instructions, from pc 2176 to 2184
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x22, x22, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# add x21, x21, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/add
data modify storage computer:cpu x21 set from storage computer:alu result
# bne x24, x22, -52
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x22
data modify storage computer:cpu pc set value 2188
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 2132
return 1
