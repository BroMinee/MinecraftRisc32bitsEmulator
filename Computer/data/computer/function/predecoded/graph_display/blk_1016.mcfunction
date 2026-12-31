# 3 instructions, from pc 1016 to 1024
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x13, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# bne x17, x14, -288
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1028
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 736
return 1
