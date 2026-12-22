# or x17, x17, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/or
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 4304
return 1
