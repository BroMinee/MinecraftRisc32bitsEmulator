# add x10, x4, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x4
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 104
return 1
