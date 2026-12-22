# addi x12, x2, 24
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 24
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1700
return 1
