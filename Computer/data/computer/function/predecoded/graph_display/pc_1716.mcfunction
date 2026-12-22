# fle.s x29, f15, f31
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f31
function computer:instruction/fle.s
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 1720
return 1
