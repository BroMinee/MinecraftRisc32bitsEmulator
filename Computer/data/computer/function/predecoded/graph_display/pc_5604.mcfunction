# bgeu x31, x9, -56
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 5608
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 5548
return 1
