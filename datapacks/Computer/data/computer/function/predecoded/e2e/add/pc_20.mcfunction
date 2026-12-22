# add x4, x3, x4
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu rs2_val set from storage computer:cpu x4
function computer:instruction/add
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
