# bgeu x11, x27, 28
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/bgeu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8664
execute unless data storage computer:alu {result: 0} run data modify storage computer:cpu pc set value 8688
return 1
