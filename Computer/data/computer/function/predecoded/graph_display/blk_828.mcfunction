# 8 instructions, from pc 828 to 856
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# sb x13, 320(x14)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},320]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:320}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:832,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:832,rest:7}
# lbu x5, 3(x15)
data modify storage computer:cpu pc set value 832
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},3]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x15",imm:3}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# addi x10, x31, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:1}
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x30, x0, 1
data modify storage computer:cpu x30 set value 1
# andi x31, x10, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 255
function computer:instruction/andi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x13, x30, 0
data modify storage computer:cpu x13 set from storage computer:cpu x30
# addi x15, x15, 3
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},3]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:3}
data modify storage computer:cpu x15 set from storage computer:alu result
# bne x5, x0, -532
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 860
execute unless score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 324
return 1
