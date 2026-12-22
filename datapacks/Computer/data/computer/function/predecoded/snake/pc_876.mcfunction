# or x17, x15, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/or
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 880
return 1
