# div x8, x8, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/div
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 272
return 1
