# 3 instructions, from pc 0 to 8
execute unless score _n_cycles Time matches 3.. run return fail
scoreboard players remove _n_cycles Time 3
scoreboard players add cycle stats 3
scoreboard players add pc_predecoded_hit alu 3
# addi x1, x0, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 16
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
# rem x2, x0, x1
data modify storage computer:cpu pc set value 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x2 set from storage computer:alu result
# rem x3, x1, x0
data modify storage computer:cpu pc set value 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
