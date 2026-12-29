# add x21, x21, x25
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/add
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 2184
return 1
