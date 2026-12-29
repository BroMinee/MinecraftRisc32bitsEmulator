# add x16, x12, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/add
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 176
return 1
