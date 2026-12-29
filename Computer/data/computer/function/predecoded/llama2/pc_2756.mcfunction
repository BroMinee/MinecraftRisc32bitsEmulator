# add x30, x19, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/add
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 2760
return 1
