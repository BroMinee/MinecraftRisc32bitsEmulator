# sub x5, x13, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 1756
return 1
