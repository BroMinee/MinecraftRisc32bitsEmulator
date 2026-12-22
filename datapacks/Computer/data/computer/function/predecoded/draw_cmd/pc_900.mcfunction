# and x10, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/and
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 904
return 1
