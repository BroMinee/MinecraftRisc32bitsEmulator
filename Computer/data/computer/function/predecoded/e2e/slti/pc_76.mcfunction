# slti x19, x1, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1
function computer:instruction/slti
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 80
return 1
