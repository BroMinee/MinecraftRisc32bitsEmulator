# and x15, x15, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/and
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 1164
return 1
