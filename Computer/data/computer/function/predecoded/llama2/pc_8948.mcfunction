# add x8, x8, x18
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/add
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 8952
return 1
