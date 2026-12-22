# slti x15, x18, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x18
data modify storage computer:cpu imm set value 1
function computer:instruction/slti
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3568
return 1
