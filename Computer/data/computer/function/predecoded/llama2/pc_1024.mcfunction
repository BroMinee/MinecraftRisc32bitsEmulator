# div x25, x6, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 1028
return 1
