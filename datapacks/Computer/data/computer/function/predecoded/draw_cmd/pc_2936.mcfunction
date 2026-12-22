# add x15, x31, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2940
return 1
