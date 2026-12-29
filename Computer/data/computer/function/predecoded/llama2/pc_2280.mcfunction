# add x29, x19, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 2284
return 1
