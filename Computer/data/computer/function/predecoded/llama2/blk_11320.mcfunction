# 3 instructions, from pc 11320 to 11328
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x14, x26, 0
data modify storage computer:cpu x14 set from storage computer:cpu x26
# addi x15, x25, 0
data modify storage computer:cpu x15 set from storage computer:cpu x25
# add x11, x27, x25
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x27",b:"x25"}
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 11332
return 1
