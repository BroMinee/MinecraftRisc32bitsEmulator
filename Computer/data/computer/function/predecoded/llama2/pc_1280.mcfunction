# add x10, x19, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 1284
return 1
