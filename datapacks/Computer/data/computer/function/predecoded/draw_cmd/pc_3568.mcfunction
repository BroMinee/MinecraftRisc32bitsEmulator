# slti x14, x19, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 1
function computer:instruction/slti
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 3572
return 1
