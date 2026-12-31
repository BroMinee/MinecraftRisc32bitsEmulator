# 18 instructions, from pc 848 to 916
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# addi x10, x0, 309
data modify storage computer:cpu x10 set value 309
# addi x12, x0, -926
data modify storage computer:cpu x12 set value -926
# addi x15, x0, -309
data modify storage computer:cpu x15 set value -309
# addi x28, x0, 166
data modify storage computer:cpu x28 set value 166
# addi x11, x0, 256
data modify storage computer:cpu x11 set value 256
# mul x10, x6, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# mul x12, x16, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/mul
data modify storage computer:cpu x12 set from storage computer:alu result
# mul x15, x17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# add x10, x10, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x12"}
data modify storage computer:cpu x10 set from storage computer:alu result
# add x10, x10, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x15"}
data modify storage computer:cpu x10 set from storage computer:alu result
# srai x10, x10, 10
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1024}
# xori x15, x10, -1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:sub","left":-1,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
# srai x15, x15, 31
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2}
# and x10, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x10 set compute default integer computer:alu/and_regs
# mul x10, x10, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# srai x10, x10, 10
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":1024}
# addi x10, x10, 90
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},90]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x10",imm:90}
data modify storage computer:cpu x10 set from storage computer:alu result
# bge x11, x10, 8
execute store result score _rs1 alu run data get storage computer:cpu x11
execute store result score _rs2 alu run data get storage computer:cpu x10
data modify storage computer:cpu pc set value 920
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 924
return 1
