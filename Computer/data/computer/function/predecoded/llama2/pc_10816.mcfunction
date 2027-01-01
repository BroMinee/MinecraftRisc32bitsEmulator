# feq.s x14, f13, f11
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f11
function computer:instruction/feq.s
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 10820
return 1
