# addi x2, x0, 1094
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1094
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
