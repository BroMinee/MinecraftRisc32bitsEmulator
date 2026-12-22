# add x4, x5, x6
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x6
function computer:instruction/add
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 40
return 1
