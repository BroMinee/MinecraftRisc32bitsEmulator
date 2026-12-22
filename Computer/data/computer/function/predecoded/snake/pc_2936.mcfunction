# or x27, x18, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/or
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 2940
return 1
