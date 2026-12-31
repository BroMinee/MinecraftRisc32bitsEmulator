# 6 instructions, from pc 492 to 512
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x14, x2, 12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:12}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x2, 8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:8}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x0, 0
data modify storage computer:cpu x12 set value 0
# addi x11, x0, -1024
data modify storage computer:cpu x11 set value -1024
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# jal x1, 188
data modify storage computer:cpu x1 set value 516
data modify storage computer:cpu pc set value 700
return 1
