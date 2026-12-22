# addi x17, x0, 5
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 5
function computer:instruction/addi
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 4760
return 1
