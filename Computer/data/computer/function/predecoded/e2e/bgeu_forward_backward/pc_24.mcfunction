# bgeu x1, x2, -4
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 28
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 20
return 1
