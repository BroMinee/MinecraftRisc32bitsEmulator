# add x13, x31, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 8280
return 1
