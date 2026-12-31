# 4 instructions, from pc 1344 to 1356
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# fsw f15, 0(x28)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fast/fsw
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:1348,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:1348,rest:3}
# addi x28, x28, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
# add x31, x31, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
# bne x9, x28, -48
execute store result score _rs1 alu run data get storage computer:cpu x9
execute store result score _rs2 alu run data get storage computer:cpu x28
data modify storage computer:cpu pc set value 1360
execute unless score _rs1 alu = _rs2 alu run data modify storage computer:cpu pc set value 1308
return 1
