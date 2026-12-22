# add x19, x19, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/add
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 2144
return 1
