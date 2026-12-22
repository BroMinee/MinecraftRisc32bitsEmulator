# addi x1, x1, 341
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 341
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 52
return 1
