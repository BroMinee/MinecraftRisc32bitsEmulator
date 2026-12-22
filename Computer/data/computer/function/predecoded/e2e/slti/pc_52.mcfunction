# slti x16, x1, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 7
function computer:instruction/slti
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 56
return 1
