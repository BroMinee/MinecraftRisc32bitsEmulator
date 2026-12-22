# addi x29, x22, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 3116
return 1
