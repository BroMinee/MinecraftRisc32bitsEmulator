# div x4, x1, x2
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
