# addi x13, x2, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 24
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 548
return 1
