# add x15, x11, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1380
return 1
