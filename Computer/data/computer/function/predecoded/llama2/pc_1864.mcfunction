# add x21, x17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 1868
return 1
