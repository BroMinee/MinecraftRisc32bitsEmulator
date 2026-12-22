# or x15, x19, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/or
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1876
return 1
