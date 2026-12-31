# 10 instructions, from pc 1936 to 1972
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# add x15, x15, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x14"}
data modify storage computer:cpu x15 set from storage computer:alu result
# lbu x12, 0(x15)
data modify storage computer:cpu pc set value 1940
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# slli x13, x12, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":1073741824},"right":2},-2147483648]}]}
# add x15, x13, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x12"}
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x30, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x30",b:"x15"}
data modify storage computer:cpu x15 set from storage computer:alu result
# lbu x15, 2(x15)
data modify storage computer:cpu pc set value 1956
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},2]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:2}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# mul x15, x15, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/mul
data modify storage computer:cpu x15 set from storage computer:alu result
# srai x15, x15, 8
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":256}
# add x15, x15, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x16"}
data modify storage computer:cpu x15 set from storage computer:alu result
# bge x31, x15, 8
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x15
data modify storage computer:cpu pc set value 1976
execute unless score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1980
return 1
