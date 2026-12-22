# addi x31, x0, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 31
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 3068
return 1
