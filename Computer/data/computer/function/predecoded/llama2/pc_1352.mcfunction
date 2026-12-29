# add x31, x31, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1356
return 1
