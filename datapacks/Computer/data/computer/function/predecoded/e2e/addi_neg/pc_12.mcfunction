# addi x1, x1, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
