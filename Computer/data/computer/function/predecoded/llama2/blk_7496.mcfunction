# 7 instructions, from pc 7496 to 7520
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# addi x14, x15, 87
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 87
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
# lui x15, 268304384
data modify storage computer:cpu x15 set value 268304384
# addi x15, x15, 1284
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 1284
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# add x15, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
# sb x14, 0(x15)
data modify storage computer:cpu pc set value 7512
data modify storage computer:cpu _mem_addr set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
execute if data storage computer:ram_268305920 {value:1} run return run function computer:cycle/__internal/block_exit {pc:7516,rest:2}
execute if score predecoded alu matches 0 run return run function computer:cycle/__internal/block_exit {pc:7516,rest:2}
# addi x15, x12, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
# jal x0, -60
data modify storage computer:cpu pc set value 7460
return 1
