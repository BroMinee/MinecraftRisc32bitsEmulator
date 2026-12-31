# 9 instructions, from pc 8476 to 8508
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# addi x14, x15, -251
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -251
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sltu x14, x0, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sltu
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x30, x13, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# sltu x13, x12, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sltu
data modify storage computer:cpu x13 set from storage computer:alu result
# and x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x5, 268304384
data modify storage computer:cpu x5 set value 268304384
# addi x14, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x5, x5, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# beq x13, x0, -344
execute store result score _rs1 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 8512
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 8164
return 1
