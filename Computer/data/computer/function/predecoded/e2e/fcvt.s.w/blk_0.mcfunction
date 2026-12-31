# 20 instructions, from pc 0 to 76
execute unless score _n_cycles Time matches 20.. run return fail
scoreboard players remove _n_cycles Time 20
scoreboard players add cycle stats 20
scoreboard players add pc_predecoded_hit alu 20
# addi x1, x0, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 42
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f31, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f31 set from storage computer:alu result
# addi x1, x0, -42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -42
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f30, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f30 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f29, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f29 set from storage computer:alu result
# addi x1, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f28, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f28 set from storage computer:alu result
# addi x1, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f27, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f27 set from storage computer:alu result
# lui x1, -2147483648
data modify storage computer:cpu x1 set value -2147483648
# xori x1, x1, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1
function computer:instruction/xori
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f26, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f26 set from storage computer:alu result
# lui x1, -2147483648
data modify storage computer:cpu x1 set value -2147483648
# fcvt.s.w f25, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f25 set from storage computer:alu result
# addi x1, x0, 256
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 256
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f24, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f24 set from storage computer:alu result
# lui x1, 16777216
data modify storage computer:cpu x1 set value 16777216
# addi x1, x1, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# fcvt.s.w f23, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
function computer:instruction/fcvt.s.w
data modify storage computer:cpu f23 set from storage computer:alu result
data modify storage computer:cpu pc set value 80
return 1
