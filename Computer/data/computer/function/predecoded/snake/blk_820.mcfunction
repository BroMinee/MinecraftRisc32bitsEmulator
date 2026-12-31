# 26 instructions, from pc 820 to 920
execute unless score _n_cycles Time matches 26.. run return fail
scoreboard players remove _n_cycles Time 26
scoreboard players add cycle stats 26
scoreboard players add pc_predecoded_hit alu 26
# lhu x31, -1048(x8)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1048]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-1048}
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
# add x29, x21, x19
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x21"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x19"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x21",b:"x19"}
data modify storage computer:cpu x29 set from storage computer:alu result
# slli x14, x27, 1
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},"right":1073741824},"right":2},-2147483648]}]}
# lbu x13, 0(x29)
data modify storage computer:cpu pc set value 832
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# andi x14, x14, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 6
function computer:instruction/andi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 3
data modify storage computer:cpu x15 set value 3
# addi x31, x31, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x31",imm:1}
data modify storage computer:cpu x31 set from storage computer:alu result
# sll x15, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sll
data modify storage computer:cpu x15 set from storage computer:alu result
# slli x31, x31, 20
data modify storage computer:cpu x31 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":2048},1048576]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":2048},"right":2},-2147483648]}]}
# srli x31, x31, 20
data modify storage computer:cpu x31 set compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":1048576},"right":4096}
# xori x15, x15, -1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:sub","left":-1,"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}}
# and x15, x15, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
data modify storage computer:cpu x15 set compute default integer computer:alu/and_regs
# sll x14, x24, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sll
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x13, x31, 1
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"},"right":1073741824},"right":2},-2147483648]}]}
# or x17, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
data modify storage computer:cpu x17 set compute default integer computer:alu/or_regs
# add x28, x9, x13
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x9",b:"x13"}
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x11, x20, 0
data modify storage computer:cpu x11 set from storage computer:cpu x20
# addi x10, x27, 0
data modify storage computer:cpu x10 set from storage computer:cpu x27
# addi x15, x0, 0
data modify storage computer:cpu x15 set value 0
# addi x14, x0, 200
data modify storage computer:cpu x14 set value 200
# addi x13, x0, 0
data modify storage computer:cpu x13 set value 0
# addi x12, x0, 255
data modify storage computer:cpu x12 set value 255
# sb x17, 0(x29)
data modify storage computer:cpu pc set value 908
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:912,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:912,rest:3}
# sh x31, -1048(x8)
data modify storage computer:cpu pc set value 912
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x8"},-1048]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x8",imm:-1048}
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:916,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:916,rest:2}
# sh x25, 0(x28)
data modify storage computer:cpu pc set value 916
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:920,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:920,rest:1}
# jal x1, 1068
data modify storage computer:cpu x1 set value 924
data modify storage computer:cpu pc set value 1988
return 1
