# add x7, x7, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 2196
return 1
