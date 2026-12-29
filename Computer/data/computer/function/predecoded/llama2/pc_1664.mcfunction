# addi x21, x21, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x21
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 1668
return 1
