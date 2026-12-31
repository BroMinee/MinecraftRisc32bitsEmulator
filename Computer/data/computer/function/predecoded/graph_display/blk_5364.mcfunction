# 3 instructions, from pc 5364 to 5372
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# add x14, x12, x31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x31"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x0, 13
data modify storage computer:cpu x13 set value 13
# jal x0, -4544
data modify storage computer:cpu pc set value 828
return 1
