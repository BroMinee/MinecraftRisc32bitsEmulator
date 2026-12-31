# div x13, x27, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1292
return 1
