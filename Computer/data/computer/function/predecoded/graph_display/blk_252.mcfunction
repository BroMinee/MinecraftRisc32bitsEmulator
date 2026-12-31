# 18 instructions, from pc 252 to 320
execute unless score _n_cycles Time matches 18.. run return fail
scoreboard players remove _n_cycles Time 18
scoreboard players add cycle stats 18
scoreboard players add pc_predecoded_hit alu 18
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f12, 1436(x15)
data modify storage computer:cpu pc set value 256
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1436
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f12 set from storage computer:alu result
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# addi x15, x15, 1252
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1252
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# lui x12, 12288
data modify storage computer:cpu x12 set value 12288
# sw x15, 12(x2)
data modify storage computer:cpu pc set value 272
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 12
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:276,rest:12}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:276,rest:12}
# addi x22, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
# addi x12, x12, -1428
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -1428
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x15, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x30, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# addi x16, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
# addi x11, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# addi x29, x0, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
# addi x28, x0, 120
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 120
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# addi x6, x0, 112
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 112
function computer:instruction/addi
data modify storage computer:cpu x6 set from storage computer:alu result
# addi x7, x0, 105
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 105
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
# addi x31, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x13, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 324
return 1
