# add x9, x19, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/add
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 1280
return 1
