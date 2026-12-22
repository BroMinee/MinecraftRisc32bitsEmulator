# addi x19, x19, 7
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu imm set value 7
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 3652
return 1
