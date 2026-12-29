# add x16, x16, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/add
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 3208
return 1
