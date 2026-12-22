# fle.s x11, f15, f30
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f30
function computer:instruction/fle.s
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 1472
return 1
