# 24 instructions, from pc 3924 to 4016
execute unless score _n_cycles Time matches 24.. run return fail
scoreboard players remove _n_cycles Time 24
scoreboard players add cycle stats 24
scoreboard players add pc_predecoded_hit alu 24
# addi x2, x2, -80
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -80
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# sw x8, 72(x2)
data modify storage computer:cpu pc set value 3928
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 72
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3932,rest:22}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3932,rest:22}
# sw x9, 68(x2)
data modify storage computer:cpu pc set value 3932
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 68
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3936,rest:21}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3936,rest:21}
# sw x19, 60(x2)
data modify storage computer:cpu pc set value 3936
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 60
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3940,rest:20}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3940,rest:20}
# sw x20, 56(x2)
data modify storage computer:cpu pc set value 3940
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 56
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3944,rest:19}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3944,rest:19}
# sw x21, 52(x2)
data modify storage computer:cpu pc set value 3944
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 52
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3948,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3948,rest:18}
# sw x24, 40(x2)
data modify storage computer:cpu pc set value 3948
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3952,rest:17}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3952,rest:17}
# sw x25, 36(x2)
data modify storage computer:cpu pc set value 3952
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 36
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3956,rest:16}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3956,rest:16}
# sw x26, 32(x2)
data modify storage computer:cpu pc set value 3956
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3960,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3960,rest:15}
# sw x27, 28(x2)
data modify storage computer:cpu pc set value 3960
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3964,rest:14}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3964,rest:14}
# sub x20, x13, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/sub
data modify storage computer:cpu x20 set from storage computer:alu result
# sw x1, 76(x2)
data modify storage computer:cpu pc set value 3968
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 76
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3972,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3972,rest:12}
# sw x18, 64(x2)
data modify storage computer:cpu pc set value 3972
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 64
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3976,rest:11}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3976,rest:11}
# sw x22, 48(x2)
data modify storage computer:cpu pc set value 3976
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 48
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3980,rest:10}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3980,rest:10}
# sw x23, 44(x2)
data modify storage computer:cpu pc set value 3980
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 44
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3984,rest:9}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3984,rest:9}
# sub x19, x12, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x19 set from storage computer:alu result
# addi x8, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x9, x11, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x25, x12, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
# addi x26, x13, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# addi x24, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
# sub x21, x10, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sub
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x27, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# blt x19, x0, 12
execute store result score _rs1 alu run data get storage computer:cpu x19
data modify storage computer:cpu pc set value 4020
execute if score _rs1 alu matches ..-1 run data modify storage computer:cpu pc set value 4028
return 1
