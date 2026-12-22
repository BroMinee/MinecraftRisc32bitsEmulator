# and x17, x17, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/and
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 1364
return 1
