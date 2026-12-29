# add x25, x8, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/add
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 8196
return 1
