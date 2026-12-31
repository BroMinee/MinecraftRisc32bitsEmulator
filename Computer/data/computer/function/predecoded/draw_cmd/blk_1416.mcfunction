# 11 instructions, from pc 1416 to 1456
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# add x28, x13, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x28 set from storage computer:alu result
# add x6, x13, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/add
data modify storage computer:cpu x6 set from storage computer:alu result
# lw x28, 32(x28)
data modify storage computer:cpu pc set value 1424
data modify storage computer:alu a set from storage computer:cpu x28
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
# lw x6, 32(x6)
data modify storage computer:cpu pc set value 1428
data modify storage computer:alu a set from storage computer:cpu x6
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
# add x10, x13, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
# sw x23, 124(x2)
data modify storage computer:cpu pc set value 1436
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 124
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1440,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1440,rest:5}
# add x13, x13, x29
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
# lw x30, 32(x13)
data modify storage computer:cpu pc set value 1444
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
# lw x10, 32(x10)
data modify storage computer:cpu pc set value 1448
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value 32
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x13, x28, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# blt x6, x28, 912
execute store result score _rs1 alu run data get storage computer:cpu x6
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1460
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 2368
return 1
