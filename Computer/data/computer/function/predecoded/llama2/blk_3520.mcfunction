# 4 instructions, from pc 3520 to 3532
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# add x6, x6, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x6",b:"x21"}
data modify storage computer:cpu x6 set from storage computer:alu result
# add x13, x18, x6
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x6"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x18",b:"x6"}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x12, x10, 0
data modify storage computer:cpu x12 set from storage computer:cpu x10
# addi x11, x23, 0
data modify storage computer:cpu x11 set from storage computer:cpu x23
data modify storage computer:cpu pc set value 3536
return 1
