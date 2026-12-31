# 8 instructions, from pc 632 to 660
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lw x16, 28(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:28}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x15, 24(x2)
data modify storage computer:cpu pc set value 636
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:24}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x14, x8, 0
data modify storage computer:cpu x14 set from storage computer:cpu x8
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# addi x13, x0, 3
data modify storage computer:cpu x13 set value 3
# addi x12, x0, 2
data modify storage computer:cpu x12 set value 2
# jal x1, 592
data modify storage computer:cpu x1 set value 664
data modify storage computer:cpu pc set value 1252
return 1
