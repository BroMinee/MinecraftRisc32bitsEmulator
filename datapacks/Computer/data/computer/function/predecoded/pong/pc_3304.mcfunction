# or x12, x9, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/or
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 3308
return 1
