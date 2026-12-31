# 4 instructions, from pc 0 to 12
execute unless score _n_cycles Time matches 4.. run return fail
scoreboard players remove _n_cycles Time 4
scoreboard players add cycle stats 4
scoreboard players add pc_predecoded_hit alu 4
# addi x1, x0, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# addi x2, x0, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x2, x2, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 1
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# bgeu x1, x2, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bgeu
data modify storage computer:cpu pc set value 16
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 20
return 1
