# add x14, x14, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/add
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 3704
return 1
