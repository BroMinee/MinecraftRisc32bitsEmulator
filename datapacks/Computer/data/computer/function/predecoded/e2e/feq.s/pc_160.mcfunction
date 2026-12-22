# feq.s x21, f0, f1
data modify storage computer:cpu rs1_val set from storage computer:cpu f0
data modify storage computer:cpu rs2_val set from storage computer:cpu f1
function computer:instruction/feq.s
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 164
return 1
