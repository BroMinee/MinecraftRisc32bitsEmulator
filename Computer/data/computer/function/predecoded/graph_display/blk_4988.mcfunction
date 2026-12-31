# 11 instructions, from pc 4988 to 5028
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# addi x9, x17, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# andi x9, x9, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x9 set from storage computer:alu result
# sltiu x20, x9, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 2
function computer:instruction/sltiu
data modify storage computer:cpu x20 set from storage computer:alu result
# sltiu x20, x20, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x20 set from storage computer:alu result
# addi x19, x17, -7
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -7
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x10, x31, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# add x14, x31, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x20, x20, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# sltiu x19, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x24, x0, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x31, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 5032
return 1
