# 9 instructions, from pc 104 to 136
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# addi x15, x0, 40
data modify storage computer:cpu x15 set value 40
# slli x11, x8, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":32768},"right":2},-2147483648]}]}
# srli x11, x11, 16
data modify storage computer:cpu x11 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},"right":65536},"right":65536}
# addi x14, x15, 0
data modify storage computer:cpu x14 set from storage computer:cpu x15
# addi x13, x15, 0
data modify storage computer:cpu x13 set from storage computer:cpu x15
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# addi x10, x0, 32
data modify storage computer:cpu x10 set value 32
# addi x8, x8, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:1}
data modify storage computer:cpu x8 set from storage computer:alu result
# jal x1, 6268
data modify storage computer:cpu x1 set value 140
data modify storage computer:cpu pc set value 6404
return 1
