# add x28, x6, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 3172
return 1
