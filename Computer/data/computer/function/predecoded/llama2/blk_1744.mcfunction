# 14 instructions, from pc 1744 to 1796
execute unless score _n_cycles Time matches 14.. run return fail
scoreboard players remove _n_cycles Time 14
scoreboard players add cycle stats 14
scoreboard players add pc_predecoded_hit alu 14
# lw x11, 36(x2)
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},36]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:36}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x0, 8(x2)
data modify storage computer:cpu pc set value 1748
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1752,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1752,rest:12}
# sw x13, 108(x2)
data modify storage computer:cpu pc set value 1752
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},108]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:108}
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1756,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1756,rest:11}
# lw x13, 8(x2)
data modify storage computer:cpu pc set value 1756
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x11, x11, 4
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},4]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:4}
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x9, x0, 0
data modify storage computer:cpu x9 set value 0
# sw x11, 28(x2)
data modify storage computer:cpu pc set value 1768
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},28]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:28}
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1772,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1772,rest:7}
# sw x18, 88(x2)
data modify storage computer:cpu pc set value 1772
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:88}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1776,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1776,rest:6}
# sw x27, 92(x2)
data modify storage computer:cpu pc set value 1776
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:92}
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1780,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1780,rest:5}
# sw x22, 96(x2)
data modify storage computer:cpu pc set value 1780
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},96]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:96}
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1784,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1784,rest:4}
# sw x19, 100(x2)
data modify storage computer:cpu pc set value 1784
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},100]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:100}
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1788,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1788,rest:3}
# addi x10, x17, 0
data modify storage computer:cpu x10 set from storage computer:cpu x17
# sw x15, 32(x2)
data modify storage computer:cpu pc set value 1792
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},32]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:32}
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1796,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1796,rest:1}
# sw x24, 104(x2)
data modify storage computer:cpu pc set value 1796
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},104]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:104}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1800
return 1
