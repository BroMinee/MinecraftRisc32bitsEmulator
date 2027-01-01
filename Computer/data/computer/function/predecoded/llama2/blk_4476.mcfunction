# 10 instructions, from pc 4476 to 4512
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# add x10, x24, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x24",b:"x23"}
data modify storage computer:cpu x10 set from storage computer:alu result
# slli x10, x10, 16
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":32768},"right":2},-2147483648]}]}
# srli x10, x10, 16
data modify storage computer:cpu x10 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":65536},"right":65536}
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 0
data modify storage computer:cpu x14 set value 0
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# addi x23, x23, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x23",imm:1}
data modify storage computer:cpu x23 set from storage computer:alu result
# jal x1, 3864
data modify storage computer:cpu x1 set value 4516
data modify storage computer:cpu pc set value 8376
return 1
