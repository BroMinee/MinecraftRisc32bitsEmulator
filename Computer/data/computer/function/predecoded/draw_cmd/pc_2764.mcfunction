# sub x11, x11, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/sub
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 2768
return 1
