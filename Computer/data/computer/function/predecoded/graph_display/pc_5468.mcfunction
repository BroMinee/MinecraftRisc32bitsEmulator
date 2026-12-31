# sub x14, x13, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sub
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 5472
return 1
