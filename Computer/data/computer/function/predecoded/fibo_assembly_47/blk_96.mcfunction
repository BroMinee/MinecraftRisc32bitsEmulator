# 5 instructions, from pc 96 to 112
execute unless score _n_cycles Time matches 5.. run return fail
scoreboard players remove _n_cycles Time 5
scoreboard players add cycle stats 5
scoreboard players add pc_predecoded_hit alu 5
# addi x17, x0, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# add x10, x4, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
# addi x17, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# addi x17, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
# jalr x0, 0(x1)
data modify storage computer:cpu pc set value 112
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set from storage computer:alu result
execute if data storage computer:alu {result: 0} run scoreboard players set done stats 1
return 1
