# add x12, x21, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 2452
return 1
