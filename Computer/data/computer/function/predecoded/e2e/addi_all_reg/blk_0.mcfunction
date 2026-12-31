# 31 instructions, from pc 0 to 120
execute unless score _n_cycles Time matches 31.. run return fail
scoreboard players remove _n_cycles Time 31
scoreboard players add cycle stats 31
scoreboard players add pc_predecoded_hit alu 31
# addi x1, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x1, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x3, x2, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x3, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x4 set from storage computer:alu result
# addi x5, x4, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x6, x5, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value 6
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x7, x6, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x8, x7, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x8, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x9, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x11, x10, 11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 11
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x12, x11, 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 12
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x13, x12, 13
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 13
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x13, 14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 14
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x14, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x15, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x17, x16, 17
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 17
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x18, x17, 18
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value 18
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# addi x19, x18, 19
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 19
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x20, x19, 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 20
function computer:instruction/addi
data modify storage computer:cpu x20 set from storage computer:alu result
# addi x21, x20, 21
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 21
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x21, 22
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 22
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x23, x22, 23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 23
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x24, x23, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 24
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x25, x24, 25
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value 25
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
# addi x26, x25, 26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 26
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x27, x26, 27
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 27
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x28, x27, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value 28
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x29, x28, 29
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 29
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x30, x29, 30
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 30
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x31, x30, 30
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 30
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 124
return 1
