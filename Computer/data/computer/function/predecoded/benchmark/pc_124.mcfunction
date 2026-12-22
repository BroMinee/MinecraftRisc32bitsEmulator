# remu x30, x14, x7
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x7
function computer:instruction/remu
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 128
return 1
