# 5 instructions, from pc 1420 to 1436
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# fsw f15, 0(x30)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1424,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1424,rest:4}
# addi x31, x31, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
# addi x30, x30, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
# add x9, x9, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/add
data modify storage computer:cpu x9 set from storage computer:alu result
# blt x31, x25, -52
execute store result score _rs1 alu run data get storage computer:cpu x31
execute store result score _rs2 alu run data get storage computer:cpu x25
data modify storage computer:cpu pc set value 1440
execute if score _rs1 alu < _rs2 alu run data modify storage computer:cpu pc set value 1384
return 1
