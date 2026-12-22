# add x23, x12, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/add
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 5556
return 1
