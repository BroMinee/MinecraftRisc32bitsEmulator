# add x15, x12, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 8356
return 1
