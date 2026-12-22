# flt.s x29, f15, f28
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f28
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 4124
return 1
