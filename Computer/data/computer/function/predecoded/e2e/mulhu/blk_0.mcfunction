# 30 instructions, from pc 0 to 116
execute unless score _n_cycles Time matches 30.. run return fail
scoreboard players remove _n_cycles Time 30
scoreboard players add cycle stats 30
scoreboard players add pc_predecoded_hit alu 30
# addi x1, x0, 3
data modify storage computer:cpu x1 set value 3
# addi x2, x0, 5
data modify storage computer:cpu x2 set value 5
# mulhu x3, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/mulhu
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x4, x0, -1
data modify storage computer:cpu x4 set value -1
# addi x5, x0, 2
data modify storage computer:cpu x5 set value 2
# mulhu x6, x4, x5
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/mulhu
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x7, x0, -1
data modify storage computer:cpu x7 set value -1
# addi x8, x0, -1
data modify storage computer:cpu x8 set value -1
# mulhu x9, x7, x8
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/mulhu
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# lui x11, 12288
data modify storage computer:cpu x11 set value 12288
# addi x11, x11, 57
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},57]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:57}
data modify storage computer:cpu x11 set from storage computer:alu result
# mulhu x12, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mulhu
data modify storage computer:cpu x12 set from storage computer:alu result
# lui x13, -2147483648
data modify storage computer:cpu x13 set value -2147483648
# addi x14, x0, 2
data modify storage computer:cpu x14 set value 2
# mulhu x15, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/mulhu
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x16, -2147483648
data modify storage computer:cpu x16 set value -2147483648
# lui x17, -2147483648
data modify storage computer:cpu x17 set value -2147483648
# mulhu x18, x16, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/mulhu
data modify storage computer:cpu x18 set from storage computer:alu result
# lui x19, 65536
data modify storage computer:cpu x19 set value 65536
# lui x20, 65536
data modify storage computer:cpu x20 set value 65536
# mulhu x21, x19, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/mulhu
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x22, x0, 1
data modify storage computer:cpu x22 set value 1
# addi x23, x0, 1
data modify storage computer:cpu x23 set value 1
# mulhu x24, x22, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/mulhu
data modify storage computer:cpu x24 set from storage computer:alu result
# lui x25, 305418240
data modify storage computer:cpu x25 set value 305418240
# addi x25, x25, 1656
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},1656]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x25",imm:1656}
data modify storage computer:cpu x25 set from storage computer:alu result
# lui x26, -1412624384
data modify storage computer:cpu x26 set value -1412624384
# addi x26, x26, 564
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},564]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x26",imm:564}
data modify storage computer:cpu x26 set from storage computer:alu result
# mulhu x27, x25, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/mulhu
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 120
return 1
