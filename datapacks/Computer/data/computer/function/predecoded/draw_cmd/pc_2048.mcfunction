# add x13, x13, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 2052
return 1
