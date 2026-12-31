# 2 instructions, from pc 820 to 824
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# add x14, x12, x31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x31"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 11
data modify storage computer:cpu x13 set value 11
data modify storage computer:cpu pc set value 828
return 1
