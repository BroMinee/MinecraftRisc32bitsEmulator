# sub x9, x11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sub
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 1788
return 1
