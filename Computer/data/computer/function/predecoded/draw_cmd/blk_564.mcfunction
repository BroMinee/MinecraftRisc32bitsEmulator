# 8 instructions, from pc 564 to 592
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lw x16, 12(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# lw x15, 8(x2)
data modify storage computer:cpu pc set value 568
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x9, 0
data modify storage computer:cpu x13 set from storage computer:cpu x9
# addi x14, x8, 96
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},96]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x8",imm:96}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x12, x0, 5
data modify storage computer:cpu x12 set value 5
# addi x11, x0, 4
data modify storage computer:cpu x11 set value 4
# addi x10, x0, 0
data modify storage computer:cpu x10 set value 0
# jal x1, 660
data modify storage computer:cpu x1 set value 596
data modify storage computer:cpu pc set value 1252
return 1
