# 32 instructions, from pc 1596 to 1720
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x14, x11, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x15, x5, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x15 set from storage computer:alu result
# sub x7, x27, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sub
data modify storage computer:cpu x7 set from storage computer:alu result
# sw x14, 84(x2)
data modify storage computer:cpu pc set value 1608
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 84
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1612,rest:28}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1612,rest:28}
# sub x14, x12, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/sub
data modify storage computer:cpu x14 set from storage computer:alu result
# sub x11, x28, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/sub
data modify storage computer:cpu x11 set from storage computer:alu result
# mul x10, x7, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# sub x6, x25, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x6 set from storage computer:alu result
# sw x14, 68(x2)
data modify storage computer:cpu pc set value 1628
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 68
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1632,rest:23}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1632,rest:23}
# sw x9, 148(x2)
data modify storage computer:cpu pc set value 1632
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 148
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1636,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1636,rest:22}
# sw x11, 80(x2)
data modify storage computer:cpu pc set value 1636
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 80
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1640,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1640,rest:21}
# lui x30, 4096
data modify storage computer:cpu x30 set value 4096
# sw x12, 88(x2)
data modify storage computer:cpu pc set value 1644
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 88
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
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
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 92
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1656,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1656,rest:17}
# addi x12, x27, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x18, 144(x2)
data modify storage computer:cpu pc set value 1660
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 144
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1664,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1664,rest:15}
# addi x27, x6, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# sw x19, 140(x2)
data modify storage computer:cpu pc set value 1668
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 140
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1672,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1672,rest:13}
# sw x20, 136(x2)
data modify storage computer:cpu pc set value 1672
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 136
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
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
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 132
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1684,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1684,rest:10}
# sub x28, x24, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/sub
data modify storage computer:cpu x28 set from storage computer:alu result
# sw x14, 72(x2)
data modify storage computer:cpu pc set value 1688
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 72
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1692,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1692,rest:8}
# add x14, x10, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x30, x30, 1772
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 1772
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x31, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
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
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sub
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x9, 76(x2)
data modify storage computer:cpu pc set value 1716
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 76
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1720,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1720,rest:1}
# sub x6, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/sub
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 1724
return 1
