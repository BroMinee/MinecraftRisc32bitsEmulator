# 9 instructions, from pc 2536 to 2568
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# add x13, x13, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x12"}
data modify storage computer:cpu x13 set from storage computer:alu result
# add x13, x30, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x30",b:"x13"}
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x13, 0(x13)
data modify storage computer:cpu pc set value 2544
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":32768},"right":2},-2147483648]}]}
# srli x14, x14, 16
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":65536},"right":65536}
# mul x13, x13, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/mul
data modify storage computer:cpu x13 set from storage computer:alu result
# srai x13, x13, 8
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":256}
# add x13, x13, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x16"}
data modify storage computer:cpu x13 set from storage computer:alu result
# bge x31, x13, 8
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x13
data modify storage computer:cpu pc set value 2572
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2576
return 1
