# 29 instructions, from pc 0 to 112
execute unless score _n_cycles Time matches 29.. run return fail
scoreboard players remove _n_cycles Time 29
scoreboard players add cycle stats 29
scoreboard players add pc_predecoded_hit alu 29
# addi x1, x0, 3
data modify storage computer:cpu x1 set value 3
# addi x2, x0, 5
data modify storage computer:cpu x2 set value 5
# mulhsu x3, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/mulhsu
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x0, -1
data modify storage computer:cpu x4 set value -1
# addi x5, x0, 2
data modify storage computer:cpu x5 set value 2
# mulhsu x6, x4, x5
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/mulhsu
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x7, x0, -1
data modify storage computer:cpu x7 set value -1
# addi x8, x0, 1
data modify storage computer:cpu x8 set value 1
# mulhsu x9, x7, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulhsu
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# addi x11, x11, 57
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},57]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:57}
data modify storage computer:cpu x11 set from storage computer:alu result
# mulhsu x12, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulhsu
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x13, -2147483648
data modify storage computer:cpu x13 set value -2147483648
# addi x13, x13, -1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},-1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:-1}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x0, 2
data modify storage computer:cpu x14 set value 2
# mulhsu x15, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/mulhsu
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x16, x0, -2
data modify storage computer:cpu x16 set value -2
# addi x17, x0, -1
data modify storage computer:cpu x17 set value -1
# mulhsu x18, x16, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/mulhsu
data modify storage computer:cpu x18 set from storage computer:alu result
# addi x19, x0, 1
data modify storage computer:cpu x19 set value 1
# addi x20, x0, -1
data modify storage computer:cpu x20 set value -1
# mulhsu x21, x19, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/mulhsu
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x0, -1
data modify storage computer:cpu x22 set value -1
# addi x23, x0, -1
data modify storage computer:cpu x23 set value -1
# mulhsu x24, x22, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/mulhsu
data modify storage computer:cpu x24 set from storage computer:alu result
# lui x25, -2147483648
data modify storage computer:cpu x25 set value -2147483648
# addi x26, x0, 2
data modify storage computer:cpu x26 set value 2
# mulhsu x27, x25, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/mulhsu
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 116
return 1
