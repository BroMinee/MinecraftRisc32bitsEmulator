# 32 instructions, from pc 52 to 176
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x13, x10, 0
data modify storage computer:cpu x13 set from storage computer:cpu x10
# lw x6, 140(x2)
data modify storage computer:cpu pc set value 56
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},140]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:140}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# lw x10, 128(x2)
data modify storage computer:cpu pc set value 60
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},128]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:128}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# lw x14, 136(x2)
data modify storage computer:cpu pc set value 64
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:136}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# lw x16, 132(x2)
data modify storage computer:cpu pc set value 68
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:132}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# div x15, x10, x6
data modify storage computer:cpu pc set value 72
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x11, 144(x2)
data modify storage computer:cpu pc set value 76
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:144}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x13, 148(x2)
data modify storage computer:cpu pc set value 80
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},148]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:148}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:84,rest:24}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:84,rest:24}
# lui x12, 16384
data modify storage computer:cpu x12 set value 16384
# addi x12, x12, 1036
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},1036]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x12",imm:1036}
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x12, 156(x2)
data modify storage computer:cpu pc set value 92
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},156]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:156}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:96,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:96,rest:21}
# addi x29, x12, 0
data modify storage computer:cpu x29 set from storage computer:cpu x12
# mul x14, x14, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
# mul x13, x13, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/mul
data modify storage computer:cpu x13 set from storage computer:alu result
# slli x28, x14, 2
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},"right":2},-2147483648]}]}
# mul x14, x14, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
# slli x13, x13, 2
data modify storage computer:cpu x13 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},"right":536870912},"right":2},-2147483648]}]}
# add x13, x13, x12
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x12"}
data modify storage computer:cpu x13 set from storage computer:alu result
# add x12, x13, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x28"}
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x13, 160(x2)
data modify storage computer:cpu pc set value 128
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},160]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:160}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:132,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:132,rest:12}
# sw x12, 168(x2)
data modify storage computer:cpu pc set value 132
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},168]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:168}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:136,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:136,rest:11}
# slli x14, x14, 2
data modify storage computer:cpu x14 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":536870912},"right":2},-2147483648]}]}
# mul x17, x6, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x17 set from storage computer:alu result
# mul x16, x15, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/mul
data modify storage computer:cpu x16 set from storage computer:alu result
# mul x17, x17, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/mul
data modify storage computer:cpu x17 set from storage computer:alu result
# mul x16, x16, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/mul
data modify storage computer:cpu x16 set from storage computer:alu result
# add x13, x12, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x17"}
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x13, 172(x2)
data modify storage computer:cpu pc set value 160
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},172]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:172}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:164,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:164,rest:4}
# add x13, x13, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x16"}
data modify storage computer:cpu x13 set from storage computer:alu result
# add x12, x13, x16
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x13"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x13",b:"x16"}
data modify storage computer:cpu x12 set from storage computer:alu result
# add x16, x12, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x17"}
data modify storage computer:cpu x16 set from storage computer:alu result
# add x28, x16, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x16",b:"x28"}
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 180
return 1
