# sra x14, x17, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sra
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1340
return 1
