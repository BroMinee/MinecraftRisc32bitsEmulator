# 8 instructions, from pc 1692 to 1720
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x15, x0, 255
data modify storage computer:cpu x15 set value 255
# addi x12, x2, 24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:24}
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x15, 0
data modify storage computer:cpu x14 set from storage computer:cpu x15
# addi x13, x15, 0
data modify storage computer:cpu x13 set from storage computer:cpu x15
# addi x11, x0, 45
data modify storage computer:cpu x11 set value 45
# sb x0, 0(x10)
data modify storage computer:cpu pc set value 1712
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1716,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1716,rest:2}
# addi x10, x0, 1
data modify storage computer:cpu x10 set value 1
# jal x1, 856
data modify storage computer:cpu x1 set value 1724
data modify storage computer:cpu pc set value 2576
return 1
