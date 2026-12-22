# slti x15, x1, -10
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -10
function computer:instruction/slti
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 48
return 1
