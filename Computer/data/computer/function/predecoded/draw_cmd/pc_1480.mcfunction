# and x5, x5, x13
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu rs2_val set from storage computer:cpu x13
function computer:instruction/and
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 1484
return 1
