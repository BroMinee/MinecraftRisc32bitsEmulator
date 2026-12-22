# sub x7, x27, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 1608
return 1
