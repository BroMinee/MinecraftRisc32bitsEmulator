# addi x13, x0, 55
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 55
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 612
return 1
