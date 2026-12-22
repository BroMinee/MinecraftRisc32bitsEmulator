# bltu x13, x10, -132
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4500
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4364
return 1
