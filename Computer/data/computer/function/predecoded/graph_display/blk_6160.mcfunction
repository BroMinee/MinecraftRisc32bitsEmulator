# 12 instructions, from pc 6160 to 6204
execute unless score _n_cycles Time matches 12.. run return fail
scoreboard players remove _n_cycles Time 12
scoreboard players add cycle stats 12
scoreboard players add pc_predecoded_hit alu 12
# addi x15, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# divu x14, x8, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/divu
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x12, x0, 46
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 46
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# sb x12, 0(x10)
data modify storage computer:cpu pc set value 6172
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6176,rest:8}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6176,rest:8}
# addi x12, x0, 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 48
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x10, x10, 3
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 3
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# remu x15, x8, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/remu
data modify storage computer:cpu x15 set from storage computer:alu result
# add x14, x14, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
# sb x14, -2(x10)
data modify storage computer:cpu pc set value 6192
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value -2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6196,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6196,rest:3}
# add x15, x15, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x15, 2(x13)
data modify storage computer:cpu pc set value 6200
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value 2
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:6204,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:6204,rest:1}
# bne x15, x12, 16
execute store result score _rs1 alu run data get storage computer:cpu x15
execute store result score _rs2 alu run data get storage computer:cpu x12
data modify storage computer:cpu pc set value 6208
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 6220
return 1
