# bgeu x15, x27, 188
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8504
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8688
return 1
