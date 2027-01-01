# 22 instructions, from pc 7364 to 7448
execute unless score _n_cycles Time matches 22.. run return fail
scoreboard players remove _n_cycles Time 22
scoreboard players add cycle stats 22
scoreboard players add pc_predecoded_hit alu 22
# addi x2, x2, -48
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},-48]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x2",imm:-48}
data modify storage computer:cpu x2 set from storage computer:alu result
# sw x20, 24(x2)
data modify storage computer:cpu pc set value 7368
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},24]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:24}
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7372,rest:20}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7372,rest:20}
# slli x20, x10, 2
data modify storage computer:cpu x20 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":536870912},4]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},"right":536870912},"right":2},-2147483648]}]}
# sw x25, 4(x2)
data modify storage computer:cpu pc set value 7376
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},4]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:4}
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7380,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7380,rest:18}
# add x15, x20, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x20"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x20",b:"x10"}
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x25, 1081344
data modify storage computer:cpu x25 set value 1081344
# slli x15, x15, 1
data modify storage computer:cpu x15 set compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},2]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},"right":1073741824},"right":2},-2147483648]}]}
# addi x25, x25, -612
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},-612]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x25",imm:-612}
data modify storage computer:cpu x25 set from storage computer:alu result
# add x15, x25, x15
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x25",b:"x15"}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x21, 20(x2)
data modify storage computer:cpu pc set value 7400
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},20]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:20}
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7404,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7404,rest:12}
# sw x22, 16(x2)
data modify storage computer:cpu pc set value 7404
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},16]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:16}
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7408,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7408,rest:11}
# sw x23, 12(x2)
data modify storage computer:cpu pc set value 7408
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},12]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:12}
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7412,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7412,rest:10}
# sw x24, 8(x2)
data modify storage computer:cpu pc set value 7412
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},8]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:8}
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7416,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7416,rest:9}
# add x15, x15, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x15"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x15",b:"x11"}
data modify storage computer:cpu x15 set from storage computer:alu result
# sw x1, 44(x2)
data modify storage computer:cpu pc set value 7420
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},44]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:44}
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7424,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7424,rest:7}
# lbu x14, 0(x15)
data modify storage computer:cpu pc set value 7424
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x0, 32
data modify storage computer:cpu x15 set value 32
# addi x21, x10, 0
data modify storage computer:cpu x21 set from storage computer:cpu x10
# addi x22, x11, 0
data modify storage computer:cpu x22 set from storage computer:cpu x11
# addi x23, x12, 0
data modify storage computer:cpu x23 set from storage computer:cpu x12
# addi x24, x13, 0
data modify storage computer:cpu x24 set from storage computer:cpu x13
# bgeu x15, x14, 152
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 7452
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7600
return 1
