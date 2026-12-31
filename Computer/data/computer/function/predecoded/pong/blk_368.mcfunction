# 7 instructions, from pc 368 to 392
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lhu x11, -1088(x18)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},-1088]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x18",imm:-1088}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# lhu x10, -1086(x19)
data modify storage computer:cpu pc set value 372
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"},-1086]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x19",imm:-1086}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x15, x0, 255
data modify storage computer:cpu x15 set value 255
# addi x14, x15, 0
data modify storage computer:cpu x14 set from storage computer:cpu x15
# addi x13, x15, 0
data modify storage computer:cpu x13 set from storage computer:cpu x15
# addi x12, x15, 0
data modify storage computer:cpu x12 set from storage computer:cpu x15
# jal x1, 2532
data modify storage computer:cpu x1 set value 396
data modify storage computer:cpu pc set value 2924
return 1
