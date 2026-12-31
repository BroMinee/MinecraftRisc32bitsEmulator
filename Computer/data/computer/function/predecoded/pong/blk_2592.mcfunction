# 8 instructions, from pc 2592 to 2620
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lui x12, 4096
data modify storage computer:cpu x12 set value 4096
# addi x12, x12, 1876
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},1876]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:1876}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 180
data modify storage computer:cpu x14 set value 180
# addi x13, x0, 255
data modify storage computer:cpu x13 set value 255
# addi x11, x0, 32
data modify storage computer:cpu x11 set value 32
# addi x10, x0, 8
data modify storage computer:cpu x10 set value 8
# jal x1, 892
data modify storage computer:cpu x1 set value 2624
data modify storage computer:cpu pc set value 3512
return 1
