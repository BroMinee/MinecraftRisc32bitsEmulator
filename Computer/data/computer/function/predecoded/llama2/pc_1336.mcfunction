# div x27, x14, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1340
return 1
