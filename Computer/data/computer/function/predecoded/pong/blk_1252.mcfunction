# 7 instructions, from pc 1252 to 1276
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lhu x11, -1082(x21)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},-1082]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:-1082}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x15, x0, 255
data modify storage computer:cpu x15 set value 255
# addi x12, x15, 0
data modify storage computer:cpu x12 set from storage computer:cpu x15
# addi x14, x0, 180
data modify storage computer:cpu x14 set value 180
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x10, x0, 2
data modify storage computer:cpu x10 set value 2
# jal x1, 1648
data modify storage computer:cpu x1 set value 1280
data modify storage computer:cpu pc set value 2924
return 1
