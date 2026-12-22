# addi x10, x0, 61
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 61
function computer:instruction/addi
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 2048
return 1
