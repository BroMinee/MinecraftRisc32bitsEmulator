# bltu x23, x14, 424
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 7156
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 7576
return 1
