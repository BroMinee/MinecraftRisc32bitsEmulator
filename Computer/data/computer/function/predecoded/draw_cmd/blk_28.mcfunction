# 32 instructions, from pc 28 to 152
execute unless score _n_cycles Time matches 32.. run return fail
scoreboard players remove _n_cycles Time 32
scoreboard players add cycle stats 32
scoreboard players add pc_predecoded_hit alu 32
# addi x8, x8, -572
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value -572
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x13, x0, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x13, 0(x8)
data modify storage computer:cpu pc set value 36
data modify storage computer:cpu _mem_addr set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:40,rest:29}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:40,rest:29}
# addi x13, x0, 27
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 27
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x13, 4(x8)
data modify storage computer:cpu pc set value 44
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:48,rest:27}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:48,rest:27}
# lui x14, -16384
data modify storage computer:cpu x14 set value -16384
# addi x13, x0, 58
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 58
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# lui x15, 20480
data modify storage computer:cpu x15 set value 20480
# addi x14, x14, -2048
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -2048
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, -2048
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -2048
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x9, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x18, x0, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 6
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# sw x13, 8(x8)
data modify storage computer:cpu pc set value 76
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:80,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:80,rest:19}
# addi x11, x0, 34
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 34
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x13, x0, 46
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 46
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x10, x0, 29
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 29
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x12, x0, 57
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 57
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x13, 12(x8)
data modify storage computer:cpu pc set value 96
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:100,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:100,rest:14}
# sw x14, 64(x8)
data modify storage computer:cpu pc set value 100
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 64
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:104,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:104,rest:13}
# addi x13, x0, 13
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 13
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sw x14, 68(x8)
data modify storage computer:cpu pc set value 108
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 68
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:112,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:112,rest:11}
# sw x14, 72(x8)
data modify storage computer:cpu pc set value 112
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 72
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:116,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:116,rest:10}
# sw x14, 80(x8)
data modify storage computer:cpu pc set value 116
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 80
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:120,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:120,rest:9}
# sw x14, 84(x8)
data modify storage computer:cpu pc set value 120
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 84
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:124,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:124,rest:8}
# sw x14, 96(x8)
data modify storage computer:cpu pc set value 124
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 96
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:128,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:128,rest:7}
# sw x14, 100(x8)
data modify storage computer:cpu pc set value 128
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 100
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:132,rest:6}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:132,rest:6}
# sw x14, 108(x8)
data modify storage computer:cpu pc set value 132
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 108
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:136,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:136,rest:5}
# sw x14, 112(x8)
data modify storage computer:cpu pc set value 136
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 112
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:140,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:140,rest:4}
# sw x14, 116(x8)
data modify storage computer:cpu pc set value 140
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 116
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:144,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:144,rest:3}
# sw x14, 128(x8)
data modify storage computer:cpu pc set value 144
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 128
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:148,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:148,rest:2}
# sw x14, 148(x8)
data modify storage computer:cpu pc set value 148
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 148
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:152,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:152,rest:1}
# sw x15, 76(x8)
data modify storage computer:cpu pc set value 152
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 76
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 156
return 1
