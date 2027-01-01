# 8 instructions, from pc 13896 to 13924
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# add x13, x26, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x26"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x26",b:"x14"}
data modify storage computer:cpu x13 set from storage computer:alu result
# lbu x10, 0(x13)
data modify storage computer:cpu pc set value 13900
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# add x14, x25, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x25",b:"x14"}
data modify storage computer:cpu x14 set from storage computer:alu result
# lbu x12, 0(x14)
data modify storage computer:cpu pc set value 13908
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# sb x10, 0(x14)
data modify storage computer:cpu pc set value 13912
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:13916,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:13916,rest:3}
# addi x15, x11, 3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:3}
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x12, 0(x13)
data modify storage computer:cpu pc set value 13920
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:13924,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:13924,rest:1}
# bgeu x15, x27, 124
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 13928
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 14048
return 1
