# addi x10, x10, 1292
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1292
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 692
return 1
