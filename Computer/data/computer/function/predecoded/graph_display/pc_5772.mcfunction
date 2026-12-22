# add x17, x17, x31
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/add
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 5776
return 1
