# add x29, x13, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 2512
return 1
