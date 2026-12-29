# bgeu x13, x14, 40
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3848
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 3884
return 1
