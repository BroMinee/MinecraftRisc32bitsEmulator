# bltu x17, x13, -24
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 9324
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9296
return 1
