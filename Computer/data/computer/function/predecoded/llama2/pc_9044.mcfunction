# bltu x18, x19, -104
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 9048
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8940
return 1
