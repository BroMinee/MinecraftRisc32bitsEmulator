# divu x14, x8, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/divu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 6168
return 1
