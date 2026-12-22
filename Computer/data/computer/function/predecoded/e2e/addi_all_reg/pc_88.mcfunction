# addi x23, x22, 23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 23
function computer:instruction/addi
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 92
return 1
