# addi x27, x0, 80
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 80
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 944
return 1
