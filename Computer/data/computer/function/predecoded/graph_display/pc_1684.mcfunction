# feq.s x31, f14, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/feq.s
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1688
return 1
