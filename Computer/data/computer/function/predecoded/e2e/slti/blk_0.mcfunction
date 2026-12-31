# 20 instructions, from pc 0 to 76
execute unless score _n_cycles Time matches 20.. run return fail
scoreboard players remove _n_cycles Time 20
scoreboard players add cycle stats 20
scoreboard players add pc_predecoded_hit alu 20
# addi x1, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x10, x1, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 10
function computer:instruction/slti
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x1, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x11, x1, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 5
function computer:instruction/slti
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x1, x0, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x12, x1, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 5
function computer:instruction/slti
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x1, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x13, x1, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -5
function computer:instruction/slti
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x1, x0, -10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -10
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x14, x1, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -5
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x1, x0, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -5
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x15, x1, -10
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -10
function computer:instruction/slti
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x1, x0, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x16, x1, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 7
function computer:instruction/slti
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x17, x1, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/slti
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x1, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x18, x1, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/slti
data modify storage computer:cpu x18 set from storage computer:alu result
# addi x1, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# slti x19, x1, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1
function computer:instruction/slti
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 80
return 1
