# 11 instructions, from pc 3288 to 3328
execute unless score _n_cycles Time matches 11.. run return fail
scoreboard players remove _n_cycles Time 11
scoreboard players add cycle stats 11
scoreboard players add pc_predecoded_hit alu 11
# lui x14, 695742464
data modify storage computer:cpu x14 set value 695742464
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# addi x14, x14, -1946
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value -1946
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x15, -736
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -736
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x13, x0, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# sh x15, 24(x2)
data modify storage computer:cpu pc set value 3308
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 24
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3312,rest:5}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3312,rest:5}
# sw x14, 20(x2)
data modify storage computer:cpu pc set value 3312
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3316,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3316,rest:4}
# sb x13, 26(x2)
data modify storage computer:cpu pc set value 3316
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 26
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3320,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3320,rest:3}
# lbu x14, 0(x18)
data modify storage computer:cpu pc set value 3320
data modify storage computer:cpu _mem_addr set from storage computer:cpu x18
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x15, x2, 27
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 27
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# beq x14, x0, 24
execute store result score _rs1 alu run data get storage computer:cpu x14
data modify storage computer:cpu pc set value 3332
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 3352
return 1
