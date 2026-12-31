# 9 instructions, from pc 1180 to 1212
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# flw f15, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# flw f14, 0(x12)
data modify storage computer:cpu pc set value 1184
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
# addi x14, x14, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# fmul.s f15, f13, f15
data modify storage computer:cpu pc set value 1192
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# addi x12, x12, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x26, x26, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
# fmul.s f15, f15, f14
data modify storage computer:cpu pc set value 1204
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/fmul.s
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
# fsw f15, -4(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -4
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1212,rest:1}
# bne x24, x14, -32
execute store result score _rs1 alu run data get storage computer:cpu x24
execute store result score _rs2 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 1216
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1180
return 1
