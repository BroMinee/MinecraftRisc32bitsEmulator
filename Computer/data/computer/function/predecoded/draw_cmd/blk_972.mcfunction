# 18 instructions, from pc 972 to 1040
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# lui x11, -675840
data modify storage computer:cpu x11 set value -675840
# lui x30, 401408
data modify storage computer:cpu x30 set value 401408
# addi x11, x11, 1024
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1024]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1024}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x30, x30, 1024
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1024]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:1024}
data modify storage computer:cpu x30 set from storage computer:alu result
# lui x29, -802816
data modify storage computer:cpu x29 set value -802816
# div x11, x11, x28
data modify storage computer:cpu pc set value 992
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x29, x29, -2048
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},-2048]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:-2048}
data modify storage computer:cpu x29 set from storage computer:alu result
# div x30, x30, x28
data modify storage computer:cpu pc set value 1000
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
# div x29, x29, x28
data modify storage computer:cpu pc set value 1004
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x11, x11, 309
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},309]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:309}
data modify storage computer:cpu x11 set from storage computer:alu result
# mul x28, x11, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x30, x30, -926
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},-926]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:-926}
data modify storage computer:cpu x30 set from storage computer:alu result
# mul x12, x30, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/mul
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x29, x29, -309
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},-309]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x29",imm:-309}
data modify storage computer:cpu x29 set from storage computer:alu result
# mul x15, x29, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# add x28, x28, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x12"}
data modify storage computer:cpu x28 set from storage computer:alu result
# add x28, x28, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x15"}
data modify storage computer:cpu x28 set from storage computer:alu result
# bge x0, x28, 76
execute store result score _rs1 alu run data get storage computer:cpu x0
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1044
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1116
return 1
