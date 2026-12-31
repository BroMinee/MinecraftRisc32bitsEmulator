# 30 instructions, from pc 5180 to 5296
execute unless score _n_cycles Time matches 30.. run return fail
scoreboard players remove _n_cycles Time 30
scoreboard players add cycle stats 30
scoreboard players add pc_predecoded_hit alu 30
# slli x13, x13, 16
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},65536]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":32768},"right":2},-2147483648]}]}
# addi x2, x2, -48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-48}
data modify storage computer:cpu x2 set from storage computer:alu result
# or x13, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x13 set compute default integer computer:alu/or_regs
# slli x14, x14, 8
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":8388608},256]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":8388608},"right":2},-2147483648]}]}
# sw x24, 12(x2)
data modify storage computer:cpu pc set value 5196
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5200,rest:25}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5200,rest:25}
# or x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x13 set compute default integer computer:alu/or_regs
# lui x15, -16777216
data modify storage computer:cpu x15 set value -16777216
# lui x24, 8192
data modify storage computer:cpu x24 set value 8192
# sw x19, 32(x2)
data modify storage computer:cpu pc set value 5212
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},32]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:32}
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5216,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5216,rest:21}
# sw x20, 28(x2)
data modify storage computer:cpu pc set value 5216
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:28}
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5220,rest:20}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5220,rest:20}
# sw x21, 24(x2)
data modify storage computer:cpu pc set value 5220
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:24}
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5224,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5224,rest:19}
# sw x22, 20(x2)
data modify storage computer:cpu pc set value 5224
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5228,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5228,rest:18}
# sw x23, 16(x2)
data modify storage computer:cpu pc set value 5228
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:16}
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5232,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5232,rest:17}
# sw x25, 8(x2)
data modify storage computer:cpu pc set value 5232
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5236,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5236,rest:16}
# sw x26, 4(x2)
data modify storage computer:cpu pc set value 5236
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5240,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5240,rest:15}
# sw x8, 44(x2)
data modify storage computer:cpu pc set value 5240
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},44]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:44}
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5244,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5244,rest:14}
# sw x9, 40(x2)
data modify storage computer:cpu pc set value 5244
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},40]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:40}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5248,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5248,rest:13}
# sw x18, 36(x2)
data modify storage computer:cpu pc set value 5248
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:36}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5252,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5252,rest:12}
# sw x27, 0(x2)
data modify storage computer:cpu pc set value 5252
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:5256,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:5256,rest:11}
# addi x20, x10, 0
data modify storage computer:cpu x20 set from storage computer:cpu x10
# addi x19, x11, 0
data modify storage computer:cpu x19 set from storage computer:cpu x11
# or x16, x13, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
data modify storage computer:cpu x16 set compute default integer computer:alu/or_regs
# addi x28, x12, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:1}
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x24, x24, -1716
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},-1716]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x24",imm:-1716}
data modify storage computer:cpu x24 set from storage computer:alu result
# addi x22, x0, 10
data modify storage computer:cpu x22 set value 10
# addi x25, x0, 57
data modify storage computer:cpu x25 set value 57
# addi x26, x0, 58
data modify storage computer:cpu x26 set value 58
# addi x23, x0, 94
data modify storage computer:cpu x23 set value 94
# addi x21, x0, 63
data modify storage computer:cpu x21 set value 63
# lui x17, 268369920
data modify storage computer:cpu x17 set value 268369920
data modify storage computer:cpu pc set value 5300
return 1
