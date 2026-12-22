# add x26, x26, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 3880
return 1
