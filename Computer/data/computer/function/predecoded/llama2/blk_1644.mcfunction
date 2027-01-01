# 8 instructions, from pc 1644 to 1672
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lw x12, 224(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},224]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:224}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x22, 52(x2)
data modify storage computer:cpu pc set value 1648
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},52]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:52}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x14, x24, 0
data modify storage computer:cpu x14 set from storage computer:cpu x24
# addi x13, x21, 0
data modify storage computer:cpu x13 set from storage computer:cpu x21
# add x12, x12, x22
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x22"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x22"}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# addi x10, x26, 0
data modify storage computer:cpu x10 set from storage computer:cpu x26
# jal x1, 4204
data modify storage computer:cpu x1 set value 1676
data modify storage computer:cpu pc set value 5876
return 1
