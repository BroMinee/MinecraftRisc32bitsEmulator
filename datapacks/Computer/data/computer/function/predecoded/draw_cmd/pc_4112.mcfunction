# add x18, x18, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 4116
return 1
