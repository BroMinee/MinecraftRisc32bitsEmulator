# remu x15, x8, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/remu
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 6188
return 1
