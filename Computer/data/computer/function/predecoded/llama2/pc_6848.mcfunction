# flt.s x15, f15, f10
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f10
function computer:instruction/flt.s
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 6852
return 1
