# flt.s x13, f15, f14
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f14
function computer:instruction/flt.s
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 3240
return 1
