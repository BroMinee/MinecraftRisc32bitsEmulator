# 2 instructions, from pc 11500 to 11504
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# add x12, x11, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x11",b:"x12"}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x10, 0
data modify storage computer:cpu x15 set from storage computer:cpu x10
data modify storage computer:cpu pc set value 11508
return 1
