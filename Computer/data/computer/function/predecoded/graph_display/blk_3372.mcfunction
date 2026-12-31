# 9 instructions, from pc 3372 to 3404
execute unless score _n_cycles Time matches 9.. run return fail
scoreboard players remove _n_cycles Time 9
scoreboard players add cycle stats 9
scoreboard players add pc_predecoded_hit alu 9
# lui x15, 8192
data modify storage computer:cpu x15 set value 8192
# flw f10, 1524(x15)
data modify storage computer:cpu pc set value 3376
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1524
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f10 set from storage computer:alu result
# lui x15, 16384
data modify storage computer:cpu x15 set value 16384
# addi x9, x0, 32
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 32
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
# addi x15, x15, -1448
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value -1448
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x10, x2, 23
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 23
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# sh x15, 20(x2)
data modify storage computer:cpu pc set value 3396
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 20
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3400,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3400,rest:2}
# sb x9, 22(x2)
data modify storage computer:cpu pc set value 3400
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 22
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:3404,rest:1}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:3404,rest:1}
# jal x1, 2836
data modify storage computer:cpu x1 set value 3408
data modify storage computer:cpu pc set value 6240
return 1
