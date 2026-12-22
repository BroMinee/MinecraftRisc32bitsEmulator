# feq.s x11, f31, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f31
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/feq.s
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1424
return 1
