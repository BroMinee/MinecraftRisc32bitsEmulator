# 24 instructions, from pc 0 to 92
execute unless score _n_cycles Time matches 24.. run return fail
scoreboard players remove _n_cycles Time 24
scoreboard players add cycle stats 24
scoreboard players add pc_predecoded_hit alu 24
# addi x1, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# sltiu x3, x1, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 10
function computer:instruction/sltiu
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x4 set from storage computer:alu result
# sltiu x5, x4, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu imm set value 5
function computer:instruction/sltiu
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x6, x0, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 42
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# sltiu x7, x6, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 42
function computer:instruction/sltiu
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x8, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# sltiu x9, x8, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sltiu x11, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/sltiu
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x0, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 100
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sltiu x13, x12, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -1
function computer:instruction/sltiu
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x0, 2046
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2046
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sltiu x15, x14, 2047
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2047
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x0, 2047
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2047
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# sltiu x17, x16, 2047
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 2047
function computer:instruction/sltiu
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x18, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# sltiu x19, x18, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x20, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# sltiu x21, x20, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x0, 1000
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1000
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# sltiu x23, x22, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value -5
function computer:instruction/sltiu
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x24, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# sltiu x25, x24, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value -1
function computer:instruction/sltiu
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 96
return 1
