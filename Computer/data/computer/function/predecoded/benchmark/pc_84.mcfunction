# sra x20, x14, x10
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/sra
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 88
return 1
