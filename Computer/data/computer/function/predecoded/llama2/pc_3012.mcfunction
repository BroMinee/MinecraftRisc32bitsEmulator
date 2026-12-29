# add x18, x18, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 3016
return 1
