# add x12, x13, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 128
return 1
