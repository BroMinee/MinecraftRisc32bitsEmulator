# 4 instructions, from pc 3776 to 3788
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# add x10, x8, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x8",b:"x21"}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x12, x18, 0
data modify storage computer:cpu x12 set from storage computer:cpu x18
# addi x11, x0, 0
data modify storage computer:cpu x11 set value 0
# jal x1, 11048
data modify storage computer:cpu x1 set value 3792
data modify storage computer:cpu pc set value 14836
return 1
