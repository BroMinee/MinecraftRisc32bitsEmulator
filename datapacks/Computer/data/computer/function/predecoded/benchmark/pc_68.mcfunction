# slt x17, x7, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/slt
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 72
return 1
