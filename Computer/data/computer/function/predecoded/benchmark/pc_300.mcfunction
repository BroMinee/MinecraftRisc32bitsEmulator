# bgeu x7, x10, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 304
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 324
return 1
