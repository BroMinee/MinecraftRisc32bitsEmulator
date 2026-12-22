# bgeu x15, x14, -324
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1112
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 784
return 1
