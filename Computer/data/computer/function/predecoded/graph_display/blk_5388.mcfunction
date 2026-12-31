# 6 instructions, from pc 5388 to 5408
execute unless score _n_cycles Time matches 6.. run return fail
scoreboard players remove _n_cycles Time 6
scoreboard players add cycle stats 6
scoreboard players add pc_predecoded_hit alu 6
# addi x17, x12, 320
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},320]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:320}
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x10, x31, 0
data modify storage computer:cpu x10 set from storage computer:cpu x31
# add x17, x17, x31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x17",b:"x31"}
data modify storage computer:cpu x17 set from storage computer:alu result
# add x13, x31, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x31",b:"x11"}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x31, x0, 254
data modify storage computer:cpu x31 set value 254
# jal x0, 60
data modify storage computer:cpu pc set value 5468
return 1
