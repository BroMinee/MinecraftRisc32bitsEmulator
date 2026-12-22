# slti x14, x11, 56
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 56
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1076
return 1
