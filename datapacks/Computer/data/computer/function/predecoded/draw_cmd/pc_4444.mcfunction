# bltu x22, x15, -56
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4448
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4388
return 1
