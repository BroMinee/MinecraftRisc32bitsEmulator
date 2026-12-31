# 9 instructions, from pc 548 to 580
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lw x15, 4(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:4}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x12, 12(x2)
data modify storage computer:cpu pc set value 552
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# sh x14, -1082(x21)
data modify storage computer:cpu pc set value 556
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},-1082]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:-1082}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:560,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:560,rest:6}
# lw x13, 0(x15)
data modify storage computer:cpu pc set value 560
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x15, 858992640
data modify storage computer:cpu x15 set value 858992640
# addi x15, x15, 819
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},819]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:819}
data modify storage computer:cpu x15 set from storage computer:alu result
# mul x13, x13, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/mul
data modify storage computer:cpu x13 set from storage computer:alu result
# lh x8, -1084(x20)
data modify storage computer:cpu pc set value 576
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},-1084]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x20",imm:-1084}
function computer:instruction/fast/lh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
# bgeu x15, x13, 996
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 584
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1576
return 1
