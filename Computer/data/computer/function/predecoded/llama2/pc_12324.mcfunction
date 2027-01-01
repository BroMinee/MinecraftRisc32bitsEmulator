# sltu x14, x0, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sltu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 12328
return 1
