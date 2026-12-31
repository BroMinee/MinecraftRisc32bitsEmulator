# fsgnjn.s f15, f13, f13
data modify storage computer:cpu rs1_val set from storage computer:cpu f13
data modify storage computer:cpu rs2_val set from storage computer:cpu f13
function computer:instruction/fsgnjn.s
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2732
return 1
