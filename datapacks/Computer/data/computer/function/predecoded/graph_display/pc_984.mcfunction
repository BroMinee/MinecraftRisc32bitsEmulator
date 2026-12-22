# add x29, x29, x28
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/add
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 988
return 1
