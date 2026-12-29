# div x12, x24, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1000
return 1
