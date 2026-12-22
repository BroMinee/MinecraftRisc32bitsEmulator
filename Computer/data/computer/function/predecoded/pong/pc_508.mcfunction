# bgeu x26, x15, 528
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 512
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 1036
return 1
