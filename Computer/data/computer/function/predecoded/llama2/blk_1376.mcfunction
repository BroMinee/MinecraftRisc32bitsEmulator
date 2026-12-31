# 2 instructions, from pc 1376 to 1380
execute unless score _n_cycles Time matches 2.. run return fail
scoreboard players remove _n_cycles Time 2
scoreboard players add cycle stats 2
scoreboard players add pc_predecoded_hit alu 2
# add x9, x21, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x11"}
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x31, x0, 0
data modify storage computer:cpu x31 set value 0
data modify storage computer:cpu pc set value 1384
return 1
