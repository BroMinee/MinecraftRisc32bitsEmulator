# flt.s x15, f12, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f12
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1072
return 1
