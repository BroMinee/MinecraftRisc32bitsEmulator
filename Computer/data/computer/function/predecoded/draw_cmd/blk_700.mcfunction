# 22 instructions, from pc 700 to 784
execute unless score _n_cycles Time matches 22.. run return fail
scoreboard players remove _n_cycles Time 22
scoreboard players add cycle stats 22
scoreboard players add pc_predecoded_hit alu 22
# addi x15, x0, 786
data modify storage computer:cpu x15 set value 786
# addi x29, x0, -659
data modify storage computer:cpu x29 set value -659
# mul x16, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x17, x0, 887
data modify storage computer:cpu x17 set value 887
# addi x6, x0, 659
data modify storage computer:cpu x6 set value 659
# mul x29, x10, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/mul
data modify storage computer:cpu x29 set from storage computer:alu result
# mul x11, x11, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/mul
data modify storage computer:cpu x11 set from storage computer:alu result
# add x29, x29, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x29",b:"x16"}
data modify storage computer:cpu x29 set from storage computer:alu result
# srai x17, x29, 10
data modify storage computer:cpu x17 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x29"},"right":1024}
# slli x16, x17, 9
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":4194304},512]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},"right":4194304},"right":2},-2147483648]}]}
# mul x10, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# sub x11, x11, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x11",b:"x16"}
data modify storage computer:cpu x11 set from storage computer:alu result
# srai x16, x11, 10
data modify storage computer:cpu x16 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":1024}
# mul x12, x12, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mul
data modify storage computer:cpu x12 set from storage computer:alu result
# mul x11, x16, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/mul
data modify storage computer:cpu x11 set from storage computer:alu result
# add x10, x10, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x12"}
data modify storage computer:cpu x10 set from storage computer:alu result
# srai x6, x10, 10
data modify storage computer:cpu x6 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1024}
# mul x28, x6, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mul
data modify storage computer:cpu x28 set from storage computer:alu result
# mul x15, x17, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# add x28, x28, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x11"}
data modify storage computer:cpu x28 set from storage computer:alu result
# add x28, x28, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x28",b:"x15"}
data modify storage computer:cpu x28 set from storage computer:alu result
# beq x28, x0, 64
execute store result score _rs1 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 788
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 848
return 1
