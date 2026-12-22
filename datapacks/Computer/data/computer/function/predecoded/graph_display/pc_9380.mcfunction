# bltu x28, x16, -36
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/bltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 9384
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9344
return 1
