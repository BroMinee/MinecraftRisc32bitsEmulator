# fsgnjn.s f31, f15, f15
data modify storage computer:cpu rs1_val set from storage computer:cpu f15
data modify storage computer:cpu rs2_val set from storage computer:cpu f15
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f31 set from storage computer:alu result
data modify storage computer:cpu pc set value 3072
return 1
