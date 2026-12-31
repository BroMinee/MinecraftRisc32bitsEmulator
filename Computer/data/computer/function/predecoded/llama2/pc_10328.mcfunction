# divu x13, x10, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/divu
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 10332
return 1
