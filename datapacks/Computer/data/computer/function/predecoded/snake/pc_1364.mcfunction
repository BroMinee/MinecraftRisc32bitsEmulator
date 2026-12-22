# sll x15, x23, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sll
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1368
return 1
