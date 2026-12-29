# slt x13, x9, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/slt
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 1628
return 1
