# bltu x10, x7, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 300
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 324
return 1
