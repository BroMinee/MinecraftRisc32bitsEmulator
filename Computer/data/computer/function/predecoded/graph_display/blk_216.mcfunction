# 9 instructions, from pc 216 to 248
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lbu x5, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
# lui x27, 12288
data modify storage computer:cpu x27 set value 12288
# lui x26, 12288
data modify storage computer:cpu x26 set value 12288
# lui x12, 12288
data modify storage computer:cpu x12 set value 12288
# sb x0, -947(x27)
data modify storage computer:cpu pc set value 232
data modify storage computer:alu a set from storage computer:cpu x27
data modify storage computer:alu b set value -947
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:236,rest:4}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:236,rest:4}
# sb x0, -948(x26)
data modify storage computer:cpu pc set value 236
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -948
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:240,rest:3}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:240,rest:3}
# addi x18, x10, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
# addi x12, x12, -1428
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -1428
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# beq x5, x0, 256
execute store result score _rs1 alu run data get storage computer:cpu x5
data modify storage computer:cpu pc set value 252
execute if score _rs1 alu matches 0 run data modify storage computer:cpu pc set value 504
return 1
