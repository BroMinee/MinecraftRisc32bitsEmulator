# bltu x29, x14, 20
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4372
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4388
return 1
