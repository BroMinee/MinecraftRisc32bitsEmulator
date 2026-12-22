# bltu x16, x12, 508
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1092
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1596
return 1
