# add x9, x9, x16
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/add
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 4108
return 1
