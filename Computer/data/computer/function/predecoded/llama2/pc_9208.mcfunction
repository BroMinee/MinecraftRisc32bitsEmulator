# add x17, x10, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 9212
return 1
