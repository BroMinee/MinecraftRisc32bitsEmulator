# slti x14, x18, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 1
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 2388
return 1
