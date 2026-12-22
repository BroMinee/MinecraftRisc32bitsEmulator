# add x13, x24, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/add
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 3816
return 1
