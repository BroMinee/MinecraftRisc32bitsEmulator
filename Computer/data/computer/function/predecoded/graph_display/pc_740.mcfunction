# bltu x16, x29, 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 744
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 928
return 1
