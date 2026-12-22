# bltu x29, x15, -276
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 644
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 364
return 1
