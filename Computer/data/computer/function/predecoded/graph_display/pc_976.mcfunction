# bltu x9, x29, 2872
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x29
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 980
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3848
return 1
