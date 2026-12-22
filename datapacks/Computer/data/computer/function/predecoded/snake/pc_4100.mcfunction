# add x6, x15, x5
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x5
function computer:instruction/add
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 4104
return 1
