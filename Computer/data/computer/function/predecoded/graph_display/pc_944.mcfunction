# add x31, x12, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 948
return 1
