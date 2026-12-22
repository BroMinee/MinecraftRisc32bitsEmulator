# add x12, x16, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/add
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 6808
return 1
