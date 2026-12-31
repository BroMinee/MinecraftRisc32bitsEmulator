# 9 instructions, from pc 596 to 628
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x16, 20(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x15, 16(x2)
data modify storage computer:cpu pc set value 600
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:16}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x8, x8, 352
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},352]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:352}
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x12, x18, 0
data modify storage computer:cpu x12 set from storage computer:cpu x18
# addi x14, x8, 0
data modify storage computer:cpu x14 set from storage computer:cpu x8
# addi x10, x9, 0
data modify storage computer:cpu x10 set from storage computer:cpu x9
# addi x13, x0, 2
data modify storage computer:cpu x13 set value 2
# addi x11, x0, 5
data modify storage computer:cpu x11 set value 5
# jal x1, 624
data modify storage computer:cpu x1 set value 632
data modify storage computer:cpu pc set value 1252
return 1
