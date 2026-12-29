# add x31, x31, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1456
return 1
