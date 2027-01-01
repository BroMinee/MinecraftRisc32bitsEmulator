# fle.s x14, f14, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f14
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fle.s
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 10868
return 1
