# 6 instructions, from pc 540 to 560
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x14, x2, 28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},28]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:28}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x2, 24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:24}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, -1024
data modify storage computer:cpu x12 set value -1024
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# jal x1, 140
data modify storage computer:cpu x1 set value 564
data modify storage computer:cpu pc set value 700
return 1
