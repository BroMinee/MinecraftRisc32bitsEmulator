# add x20, x20, x21
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x21
function computer:instruction/add
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 3104
return 1
