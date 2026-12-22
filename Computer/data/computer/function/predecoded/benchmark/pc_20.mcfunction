# addi x7, x0, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 42
function computer:instruction/addi
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
