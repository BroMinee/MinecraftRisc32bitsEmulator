# div x30, x30, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 1112
return 1
