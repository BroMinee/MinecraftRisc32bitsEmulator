# xor x18, x7, x11
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/xor
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 80
return 1
