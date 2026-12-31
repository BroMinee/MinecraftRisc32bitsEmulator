# 10 instructions, from pc 0 to 36
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# addi x1, x0, 31
data modify storage computer:cpu x1 set value 31
# addi x2, x0, 1
data modify storage computer:cpu x2 set value 1
# sub x3, x2, x1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x2",b:"x1"}
data modify storage computer:cpu x3 set from storage computer:alu result
# sub x4, x1, x2
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x1",b:"x2"}
data modify storage computer:cpu x4 set from storage computer:alu result
# sub x5, x3, x3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x3",b:"x3"}
data modify storage computer:cpu x5 set from storage computer:alu result
# sub x6, x0, x0
data modify storage computer:cpu x6 set value 0
# sub x7, x4, x3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x4"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x4",b:"x3"}
data modify storage computer:cpu x7 set from storage computer:alu result
# sub x8, x3, x4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x4"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x3",b:"x4"}
data modify storage computer:cpu x8 set from storage computer:alu result
# sub x9, x3, x8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x3",b:"x8"}
data modify storage computer:cpu x9 set from storage computer:alu result
# sub x10, x8, x3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x3"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x8",b:"x3"}
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
