# 7 instructions, from pc 0 to 24
execute unless score _n_cycles Time matches 7.. run return fail
scoreboard players remove _n_cycles Time 7
scoreboard players add cycle stats 7
scoreboard players add pc_predecoded_hit alu 7
# lui x1, 1073737728
data modify storage computer:cpu x1 set value 1073737728
# addi x1, x1, 477
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 477
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# lui x2, -4096
data modify storage computer:cpu x2 set value -4096
# addi x2, x2, 2046
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 2046
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# addi x2, x2, 2046
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 2046
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
# rem x3, x2, x1
data modify storage computer:cpu pc set value 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
# rem x4, x1, x2
data modify storage computer:cpu pc set value 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
