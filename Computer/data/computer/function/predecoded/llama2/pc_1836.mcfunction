# add x20, x13, x18
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/add
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 1840
return 1
