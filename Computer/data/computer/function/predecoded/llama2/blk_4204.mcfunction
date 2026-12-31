# 8 instructions, from pc 4204 to 4232
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# lw x12, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x15, 4(x14)
data modify storage computer:cpu pc set value 4208
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4212,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4212,rest:6}
# lw x11, 264(x2)
data modify storage computer:cpu pc set value 4212
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},264]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:264}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x15, x15, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:1}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x12, 0(x14)
data modify storage computer:cpu pc set value 4220
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:4224,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:4224,rest:3}
# addi x13, x13, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x13",imm:4}
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x14, x14, 8
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},8]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x14",imm:8}
data modify storage computer:cpu x14 set from storage computer:alu result
# blt x15, x11, -28
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x11
data modify storage computer:cpu pc set value 4236
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 4204
return 1
