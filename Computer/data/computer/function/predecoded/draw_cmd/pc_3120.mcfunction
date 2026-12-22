# add x25, x25, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/add
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 3124
return 1
