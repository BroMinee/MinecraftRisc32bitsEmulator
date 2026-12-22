# addi x15, x0, 251
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 251
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 8936
return 1
