# add x30, x28, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 184
return 1
