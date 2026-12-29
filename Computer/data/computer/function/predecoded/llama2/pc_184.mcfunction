# add x17, x30, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 188
return 1
