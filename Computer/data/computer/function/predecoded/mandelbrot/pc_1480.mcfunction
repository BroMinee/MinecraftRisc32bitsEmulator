# or x12, x7, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/or
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1484
return 1
