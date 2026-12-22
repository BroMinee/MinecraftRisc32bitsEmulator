# slti x13, x1, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -5
function computer:instruction/slti
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 32
return 1
