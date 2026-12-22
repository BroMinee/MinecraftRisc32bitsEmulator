# or x14, x11, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/or
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 5712
return 1
