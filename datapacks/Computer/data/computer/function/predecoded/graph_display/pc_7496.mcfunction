# add x27, x27, x30
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/add
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 7500
return 1
