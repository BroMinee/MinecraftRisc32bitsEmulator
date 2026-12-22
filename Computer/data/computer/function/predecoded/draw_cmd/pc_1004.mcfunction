# div x29, x29, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1008
return 1
