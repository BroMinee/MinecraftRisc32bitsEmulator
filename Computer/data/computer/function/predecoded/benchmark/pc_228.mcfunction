# fmin.s f15, f4, f5
data modify storage computer:cpu rs1_val set from storage computer:cpu f4
data modify storage computer:cpu rs2_val set from storage computer:cpu f5
function computer:instruction/fmin.s
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 232
return 1
