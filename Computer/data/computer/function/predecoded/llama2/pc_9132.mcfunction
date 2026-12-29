# sub x15, x0, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 9136
return 1
