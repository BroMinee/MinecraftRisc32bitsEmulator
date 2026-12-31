# 32 instructions, from pc 1596 to 1720
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x14, x11, 1
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"},1]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x11",imm:1}
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x15, x5, x10
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x5"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x5",b:"x10"}
data modify storage computer:cpu x15 set from storage computer:alu result
# sub x7, x27, x7
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x27"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x7"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x27",b:"x7"}
data modify storage computer:cpu x7 set from storage computer:alu result
# sw x14, 84(x2)
data modify storage computer:cpu pc set value 1608
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},84]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:84}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1612,rest:28}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1612,rest:28}
# sub x14, x12, x28
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x12"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x12",b:"x28"}
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x11, x28, x31
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x28"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x31"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x28",b:"x31"}
data modify storage computer:cpu x11 set from storage computer:alu result
# mul x10, x7, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# sub x6, x25, x24
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x25"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x25",b:"x24"}
data modify storage computer:cpu x6 set from storage computer:alu result
# sw x14, 68(x2)
data modify storage computer:cpu pc set value 1628
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},68]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:68}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1632,rest:23}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1632,rest:23}
# sw x9, 148(x2)
data modify storage computer:cpu pc set value 1632
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},148]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:148}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1636,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1636,rest:22}
# sw x11, 80(x2)
data modify storage computer:cpu pc set value 1636
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},80]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:80}
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1640,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1640,rest:21}
# lui x30, 4096
data modify storage computer:cpu x30 set value 4096
# sw x12, 88(x2)
data modify storage computer:cpu pc set value 1644
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},88]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:88}
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1648,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1648,rest:19}
# mul x14, x24, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x5, 92(x2)
data modify storage computer:cpu pc set value 1652
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},92]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:92}
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1656,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1656,rest:17}
# addi x12, x27, 0
data modify storage computer:cpu x12 set from storage computer:cpu x27
# sw x18, 144(x2)
data modify storage computer:cpu pc set value 1660
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},144]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:144}
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1664,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1664,rest:15}
# addi x27, x6, 0
data modify storage computer:cpu x27 set from storage computer:cpu x6
# sw x19, 140(x2)
data modify storage computer:cpu pc set value 1668
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},140]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:140}
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1672,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1672,rest:13}
# sw x20, 136(x2)
data modify storage computer:cpu pc set value 1672
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},136]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:136}
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1676,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1676,rest:12}
# mul x11, x7, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/mul
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x21, 132(x2)
data modify storage computer:cpu pc set value 1680
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},132]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:132}
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1684,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1684,rest:10}
# sub x28, x24, x17
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x24"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x17"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x24",b:"x17"}
data modify storage computer:cpu x28 set from storage computer:alu result
# sw x14, 72(x2)
data modify storage computer:cpu pc set value 1688
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},72]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:72}
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1692,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1692,rest:8}
# add x14, x10, x14
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x10"},{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"}]}
execute if score _ok alu matches 0 run function computer:alu/int/add_overflow_regs {a:"x10",b:"x14"}
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x30, x30, 1772
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x30"},1772]}
execute if score _ok alu matches 0 run function computer:alu/int/addi_overflow_regs {a:"x30",imm:1772}
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x31, x0, 255
data modify storage computer:cpu x31 set value 255
# mul x9, x17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x9 set from storage computer:alu result
# mul x13, x15, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/mul
data modify storage computer:cpu x13 set from storage computer:alu result
# sub x14, x14, x9
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x9"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x14",b:"x9"}
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x9, 76(x2)
data modify storage computer:cpu pc set value 1716
execute store success score _ok alu store result storage computer:cpu _mem_addr int 1 run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:storage","storage":"computer:cpu","path":"x2"},76]}
execute if score _ok alu matches 0 run function computer:memory/__internal/addr_overflow {a:"x2",imm:76}
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1720,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1720,rest:1}
# sub x6, x14, x11
execute store success score _ok alu store result storage computer:alu result int 1 run compute default integer {"type":"minecraft:sub","left":{"type":"minecraft:storage","storage":"computer:cpu","path":"x14"},"right":{"type":"minecraft:storage","storage":"computer:cpu","path":"x11"}}
execute if score _ok alu matches 0 run function computer:alu/int/sub_overflow_regs {a:"x14",b:"x11"}
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 1724
return 1
