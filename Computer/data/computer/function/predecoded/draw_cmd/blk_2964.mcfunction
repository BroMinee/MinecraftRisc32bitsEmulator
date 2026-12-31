# 9 instructions, from pc 2964 to 2996
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# add x14, x13, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x12"}
data modify storage computer:cpu x14 set from storage computer:alu result
# add x14, x31, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x31",b:"x14"}
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x14, 1(x14)
data modify storage computer:cpu pc set value 2972
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x15, x15, 16
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":32768},"right":2},-2147483648]}]}
# srli x15, x15, 16
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":65536},"right":65536}
# mul x14, x14, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
# srai x14, x14, 8
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":256}
# add x14, x14, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x14",b:"x23"}
data modify storage computer:cpu x14 set from storage computer:alu result
# bge x17, x14, 8
execute store result score _rs1 alu run data get storage computer:cpu x17
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3000
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 3004
return 1
