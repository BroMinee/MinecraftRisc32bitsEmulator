# bltu x6, x14, 372
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 2560
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 2928
return 1
