# bltu x31, x21, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5540
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5552
return 1
