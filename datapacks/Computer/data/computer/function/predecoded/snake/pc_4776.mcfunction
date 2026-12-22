# bltu x12, x15, 48
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4780
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4824
return 1
