# bgeu x12, x15, -16
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 272
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 252
return 1
