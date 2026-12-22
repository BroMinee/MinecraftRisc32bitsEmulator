# div x16, x16, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 840
return 1
