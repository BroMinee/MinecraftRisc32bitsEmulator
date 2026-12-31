# 7 instructions, from pc 1656 to 1680
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lw x12, 164(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},164]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:164}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x10, x8, 0
data modify storage computer:cpu x10 set from storage computer:cpu x8
# addi x14, x23, 0
data modify storage computer:cpu x14 set from storage computer:cpu x23
# add x12, x12, x21
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x21"}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x13, x20, 0
data modify storage computer:cpu x13 set from storage computer:cpu x20
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# jal x1, 3188
data modify storage computer:cpu x1 set value 1684
data modify storage computer:cpu pc set value 4868
return 1
