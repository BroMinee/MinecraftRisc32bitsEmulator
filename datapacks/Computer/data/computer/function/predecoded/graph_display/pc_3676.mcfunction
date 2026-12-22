# flt.s x29, f6, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f6
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/flt.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 3680
return 1
