# bltu x14, x15, 1072
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1724
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2792
return 1
