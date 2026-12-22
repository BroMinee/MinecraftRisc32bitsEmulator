# div x6, x10, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 844
return 1
