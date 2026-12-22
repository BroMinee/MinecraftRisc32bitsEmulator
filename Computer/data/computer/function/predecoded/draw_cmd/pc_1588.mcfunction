# sub x22, x22, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 1592
return 1
