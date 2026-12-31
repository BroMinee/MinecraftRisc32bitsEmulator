# 8 instructions, from pc 2680 to 2708
execute unless score _n_cycles Time matches 8.. run return fail
scoreboard players remove _n_cycles Time 8
scoreboard players add cycle stats 8
scoreboard players add pc_predecoded_hit alu 8
# addi x15, x0, 255
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 255
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# addi x12, x2, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
# addi x14, x15, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# addi x13, x15, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
# addi x11, x0, 44
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 44
function computer:instruction/addi
data modify storage computer:cpu x11 set from storage computer:alu result
# sb x0, 0(x10)
data modify storage computer:cpu pc set value 2700
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:2704,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:2704,rest:2}
# addi x10, x0, 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 12
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
# jal x1, 804
data modify storage computer:cpu x1 set value 2712
data modify storage computer:cpu pc set value 3512
return 1
