# 32 instructions, from pc 136 to 260
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# lbu x15, 520(x21)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},520]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:520}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lbu x14, 519(x21)
data modify storage computer:cpu pc set value 140
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},519]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:519}
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x9, 8192
data modify storage computer:cpu x9 set value 8192
# andi x15, x15, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -4
function computer:instruction/andi
data modify storage computer:cpu x15 set from storage computer:alu result
# ori x15, x15, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1
function computer:instruction/ori
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x15, 520(x21)
data modify storage computer:cpu pc set value 156
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},520]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:520}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:160,rest:26}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:160,rest:26}
# lui x15, 136253440
data modify storage computer:cpu x15 set value 136253440
# addi x15, x15, -2018
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-2018]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-2018}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x15, -1052(x9)
data modify storage computer:cpu pc set value 168
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},-1052]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x9",imm:-1052}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:172,rest:23}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:172,rest:23}
# andi x14, x14, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 15
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x15, 4096
data modify storage computer:cpu x15 set value 4096
# ori x14, x14, 80
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 80
function computer:instruction/ori
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, -2016
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},-2016]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x15",imm:-2016}
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x9, x9, -1052
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},-1052]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x9",imm:-1052}
data modify storage computer:cpu x9 set from storage computer:alu result
# sb x14, 519(x21)
data modify storage computer:cpu pc set value 192
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},519]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x21",imm:519}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:196,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:196,rest:17}
# sh x15, 4(x9)
data modify storage computer:cpu pc set value 196
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x9",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:200,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:200,rest:16}
# lui x14, 16384
data modify storage computer:cpu x14 set value 16384
# addi x15, x0, 1
data modify storage computer:cpu x15 set value 1
# lui x16, 16384
data modify storage computer:cpu x16 set value 16384
# sb x15, -1049(x14)
data modify storage computer:cpu pc set value 212
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},-1049]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x14",imm:-1049}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:216,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:216,rest:12}
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 130
data modify storage computer:cpu x14 set value 130
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# addi x11, x0, 32
data modify storage computer:cpu x11 set value 32
# addi x10, x0, 30
data modify storage computer:cpu x10 set value 30
# sb x0, -1050(x16)
data modify storage computer:cpu pc set value 240
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},-1050]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x16",imm:-1050}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:244,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:244,rest:5}
# lui x18, 16384
data modify storage computer:cpu x18 set value 16384
# lui x16, 16384
data modify storage computer:cpu x16 set value 16384
# addi x24, x0, 3
data modify storage computer:cpu x24 set value 3
# lui x8, 16384
data modify storage computer:cpu x8 set value 16384
# addi x23, x0, 2
data modify storage computer:cpu x23 set value 2
data modify storage computer:cpu pc set value 264
return 1
