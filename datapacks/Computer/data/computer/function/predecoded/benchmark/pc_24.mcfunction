# slti x28, x7, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 100
function computer:instruction/slti
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
