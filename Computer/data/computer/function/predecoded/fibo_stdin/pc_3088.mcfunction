# add x15, x15, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3092
return 1
