# 6 instructions, from pc 0 to 20
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# lui x2, 1147666432
data modify storage computer:cpu x2 set value 1147666432
# addi x2, x2, 1094
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},1094]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:1094}
data modify storage computer:cpu x2 set from storage computer:alu result
# srai x3, x2, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":2}
# srai x3, x3, 1
data modify storage computer:cpu x3 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":2}
# srai x4, x2, 2
data modify storage computer:cpu x4 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":4}
# srai x5, x2, 15
data modify storage computer:cpu x5 set compute default integer {"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":32768}
data modify storage computer:cpu pc set value 24
return 1
