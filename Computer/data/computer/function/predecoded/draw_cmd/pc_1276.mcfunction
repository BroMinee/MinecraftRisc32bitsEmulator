# add x12, x13, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1280
return 1
