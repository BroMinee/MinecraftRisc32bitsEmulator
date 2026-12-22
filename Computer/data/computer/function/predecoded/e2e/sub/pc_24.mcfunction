# sub x7, x4, x3
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x3
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
