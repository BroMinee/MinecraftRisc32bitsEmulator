# 27 instructions, from pc 1536 to 1640
execute unless score _n_cycles Time matches 27.. run return fail
scoreboard players remove _n_cycles Time 27
scoreboard players add cycle stats 27
scoreboard players add pc_predecoded_hit alu 27
# lw x15, 204(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},204]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:204}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x12, 220(x2)
data modify storage computer:cpu pc set value 1540
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},220]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:220}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x17, 296(x2)
data modify storage computer:cpu pc set value 1544
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},296]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:296}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
# mul x20, x15, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/mul
data modify storage computer:cpu x20 set from storage computer:alu result
# sw x15, 96(x2)
data modify storage computer:cpu pc set value 1552
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:96}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1556,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1556,rest:22}
# lw x15, 24(x2)
data modify storage computer:cpu pc set value 1556
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:24}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x21, 20(x2)
data modify storage computer:cpu pc set value 1560
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
# lw x16, 300(x2)
data modify storage computer:cpu pc set value 1564
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},300]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:300}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
# add x12, x12, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x12",b:"x15"}
data modify storage computer:cpu x12 set from storage computer:alu result
# lw x15, 40(x2)
data modify storage computer:cpu pc set value 1572
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},40]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:40}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# lw x9, 260(x2)
data modify storage computer:cpu pc set value 1576
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},260]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:260}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
# lw x27, 276(x2)
data modify storage computer:cpu pc set value 1580
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},276]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:276}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x14, x21, 0
data modify storage computer:cpu x14 set from storage computer:cpu x21
# mul x20, x20, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x20 set from storage computer:alu result
# lw x15, 68(x2)
data modify storage computer:cpu pc set value 1592
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},68]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:68}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x10, x27, 0
data modify storage computer:cpu x10 set from storage computer:cpu x27
# addi x11, x9, 0
data modify storage computer:cpu x11 set from storage computer:cpu x9
# addi x13, x21, 0
data modify storage computer:cpu x13 set from storage computer:cpu x21
# sw x17, 12(x2)
data modify storage computer:cpu pc set value 1608
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1612,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1612,rest:8}
# sw x16, 64(x2)
data modify storage computer:cpu pc set value 1612
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},64]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:64}
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1616,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1616,rest:7}
# add x28, x20, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x15"}
data modify storage computer:cpu x28 set from storage computer:alu result
# slli x28, x28, 2
data modify storage computer:cpu x28 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},"right":536870912},"right":2},-2147483648]}]}
# add x26, x17, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x17",b:"x28"}
data modify storage computer:cpu x26 set from storage computer:alu result
# add x8, x16, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x16"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x16",b:"x28"}
data modify storage computer:cpu x8 set from storage computer:alu result
# sw x26, 280(x2)
data modify storage computer:cpu pc set value 1632
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},280]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:280}
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1636,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1636,rest:2}
# sw x8, 284(x2)
data modify storage computer:cpu pc set value 1636
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},284]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:284}
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1640,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1640,rest:1}
# jal x1, 4236
data modify storage computer:cpu x1 set value 1644
data modify storage computer:cpu pc set value 5876
return 1
