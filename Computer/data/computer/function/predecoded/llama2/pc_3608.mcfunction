# add x30, x14, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/add
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3612
return 1
