# 5 instructions, from pc 0 to 16
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x2, x2, 256
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},256]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:256}
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x1, x1, 256
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x1"},256]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x1",imm:256}
data modify storage computer:cpu x1 set from storage computer:alu result
# lbu x3, 4(x0)
data modify storage computer:cpu pc set value 8
data modify storage computer:alu a set from storage computer:cpu x0
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
# addi x1, x0, 8
data modify storage computer:cpu x1 set value 8
# lbu x4, -4(x1)
data modify storage computer:cpu pc set value 16
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 20
return 1
