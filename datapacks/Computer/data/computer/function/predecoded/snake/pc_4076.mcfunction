# and x13, x13, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 4080
return 1
