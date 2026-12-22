# addi x22, x16, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 3560
return 1
