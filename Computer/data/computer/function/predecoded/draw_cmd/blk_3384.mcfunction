# 29 instructions, from pc 3384 to 3496
execute unless score _n_cycles Time matches 29.. run return fail
scoreboard players remove _n_cycles Time 29
scoreboard players add cycle stats 29
scoreboard players add pc_predecoded_hit alu 29
# lui x14, 4096
data modify storage computer:cpu x14 set value 4096
# addi x13, x11, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x30, x14, 1772
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1772
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# lw x14, 56(x2)
data modify storage computer:cpu pc set value 3396
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 56
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# sw x13, 28(x2)
data modify storage computer:cpu pc set value 3400
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 28
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3404,rest:24}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3404,rest:24}
# lw x13, 60(x2)
data modify storage computer:cpu pc set value 3404
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 60
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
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
# mul x28, x25, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x28 set from storage computer:alu result
# sub x12, x14, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sub
data modify storage computer:cpu x12 set from storage computer:alu result
# sw x12, 32(x2)
data modify storage computer:cpu pc set value 3424
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3428,rest:18}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3428,rest:18}
# addi x6, x0, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 15
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x17, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# sw x5, 36(x2)
data modify storage computer:cpu pc set value 3436
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 36
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3440,rest:15}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3440,rest:15}
# mul x10, x14, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/mul
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x28, 40(x2)
data modify storage computer:cpu pc set value 3444
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 40
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3448,rest:13}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3448,rest:13}
# mul x14, x24, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/mul
data modify storage computer:cpu x14 set from storage computer:alu result
# add x11, x28, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
# sub x28, x25, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
data modify storage computer:cpu x28 set from storage computer:alu result
# mul x26, x13, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/mul
data modify storage computer:cpu x26 set from storage computer:alu result
# sub x11, x11, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sub
data modify storage computer:cpu x11 set from storage computer:alu result
# sw x14, 44(x2)
data modify storage computer:cpu pc set value 3468
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 44
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3472,rest:7}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3472,rest:7}
# sub x8, x11, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/sub
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x21, x8, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
# addi x8, x27, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
# addi x27, x23, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
# addi x23, x22, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
# addi x22, x26, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x26, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 3500
return 1
