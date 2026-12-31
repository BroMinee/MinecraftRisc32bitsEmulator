# 7 instructions, from pc 4280 to 4304
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x14, x5, -48
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value -48
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# andi x8, x14, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x10, x5, -46
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value -46
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sltiu x17, x8, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 10
function computer:instruction/sltiu
data modify storage computer:cpu x17 set from storage computer:alu result
# sltiu x10, x10, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x10 set from storage computer:alu result
# or x17, x17, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/or
data modify storage computer:cpu x17 set from storage computer:alu result
# beq x17, x0, 244
execute store result score _rs1 alu run data get storage computer:cpu x17
data modify storage computer:cpu pc set value 4308
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 4548
return 1
