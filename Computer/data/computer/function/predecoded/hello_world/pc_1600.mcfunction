# bltu x21, x27, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1604
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1624
return 1
