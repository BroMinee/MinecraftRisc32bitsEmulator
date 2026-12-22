# slti x17, x1, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 0
function computer:instruction/slti
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 64
return 1
