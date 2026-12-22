# bltu x10, x8, 420
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x8
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 4316
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 4732
return 1
