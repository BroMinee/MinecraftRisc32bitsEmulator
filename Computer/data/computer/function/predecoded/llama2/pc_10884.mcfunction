# fle.s x15, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 10888
return 1
