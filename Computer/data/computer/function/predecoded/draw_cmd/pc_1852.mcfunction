# or x15, x15, x18
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1856
return 1
