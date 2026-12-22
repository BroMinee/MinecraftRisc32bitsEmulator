# bltu x8, x14, 264
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 124
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 384
return 1
