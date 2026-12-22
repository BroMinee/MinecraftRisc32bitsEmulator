# add x11, x11, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 540
return 1
