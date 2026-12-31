# 11 instructions, from pc 4988 to 5028
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# addi x9, x17, -3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},-3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x17",imm:-3}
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
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},-7]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x17",imm:-7}
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x10, x31, 0
data modify storage computer:cpu x10 set from storage computer:cpu x31
# add x14, x31, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x31",b:"x11"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x20, x20, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x20",imm:1}
data modify storage computer:cpu x20 set from storage computer:alu result
# sltiu x19, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x24, x0, 7
data modify storage computer:cpu x24 set value 7
# addi x31, x0, 1
data modify storage computer:cpu x31 set value 1
data modify storage computer:cpu pc set value 5032
return 1
