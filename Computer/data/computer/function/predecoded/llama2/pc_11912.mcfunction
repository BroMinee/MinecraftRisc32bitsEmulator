# divu x6, x30, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/divu
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 11916
return 1
