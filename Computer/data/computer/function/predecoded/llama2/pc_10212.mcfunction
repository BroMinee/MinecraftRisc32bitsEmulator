# flt.s x14, f10, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f10
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 10216
return 1
