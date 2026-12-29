# bgeu x14, x12, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 9688
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 9712
return 1
