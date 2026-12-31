# 10 instructions, from pc 5552 to 5588
execute unless score _n_cycles Time matches 10.. run return fail
scoreboard players remove _n_cycles Time 10
scoreboard players add cycle stats 10
scoreboard players add pc_predecoded_hit alu 10
# add x23, x12, x23
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x23"}
data modify storage computer:cpu x23 set from storage computer:alu result
# sb x17, 320(x23)
data modify storage computer:cpu pc set value 5556
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x23"},320]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x23",imm:320}
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5560,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5560,rest:8}
# lbu x5, 1(x15)
data modify storage computer:cpu pc set value 5560
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:1}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x11, x11, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x30, x0, 1
data modify storage computer:cpu x30 set value 1
# andi x31, x11, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x15, x8, 0
data modify storage computer:cpu x15 set from storage computer:cpu x8
# addi x11, x13, 0
data modify storage computer:cpu x11 set from storage computer:cpu x13
# addi x13, x30, 0
data modify storage computer:cpu x13 set from storage computer:cpu x30
# beq x5, x0, 8
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 5592
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 5596
return 1
