# 5 instructions, from pc 3516 to 3532
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x15, x10, 0
data modify storage computer:cpu x15 set from storage computer:cpu x10
# addi x11, x2, 20
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:20}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x10, x18, 1288
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x18"},1288]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x18",imm:1288}
data modify storage computer:cpu x10 set from storage computer:alu result
# sb x0, 0(x15)
data modify storage computer:cpu pc set value 3528
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3532,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3532,rest:1}
# jal x1, 4156
data modify storage computer:cpu x1 set value 3536
data modify storage computer:cpu pc set value 7688
return 1
