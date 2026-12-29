# add x10, x10, x9
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x9
function computer:instruction/add
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 2680
return 1
