# div x15, x15, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1892
return 1
