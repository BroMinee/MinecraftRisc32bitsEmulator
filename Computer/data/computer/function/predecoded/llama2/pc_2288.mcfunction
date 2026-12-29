# add x28, x28, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/add
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 2292
return 1
