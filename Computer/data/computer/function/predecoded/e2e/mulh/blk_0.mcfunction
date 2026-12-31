# 31 instructions, from pc 0 to 120
execute unless score _n_cycles Time matches 31.. run return fail
scoreboard players remove _n_cycles Time 31
scoreboard players add cycle stats 31
scoreboard players add pc_predecoded_hit alu 31
# addi x1, x0, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# mulh x3, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/mulh
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x4 set from storage computer:alu result
# addi x5, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x5 set from storage computer:alu result
# mulh x6, x4, x5
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/mulh
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x7, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x8, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# mulh x9, x7, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulh
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# addi x11, x11, 57
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 57
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# mulh x12, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulh
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x13, -2147483648
data modify storage computer:cpu x13 set value -2147483648
# addi x13, x13, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# mulh x15, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/mulh
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x0, -2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -2
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x17, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# mulh x18, x16, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/mulh
data modify storage computer:cpu x18 set from storage computer:alu result
# lui x19, -2147483648
data modify storage computer:cpu x19 set value -2147483648
# lui x20, -2147483648
data modify storage computer:cpu x20 set value -2147483648
# mulh x21, x19, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/mulh
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x23, x0, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# mulh x24, x22, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/mulh
data modify storage computer:cpu x24 set from storage computer:alu result
# lui x25, -2147483648
data modify storage computer:cpu x25 set value -2147483648
# addi x25, x25, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
# lui x26, -2147483648
data modify storage computer:cpu x26 set value -2147483648
# addi x26, x26, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# mulh x27, x25, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/mulh
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 124
return 1
