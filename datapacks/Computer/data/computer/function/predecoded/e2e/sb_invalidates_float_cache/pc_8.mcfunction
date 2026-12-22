# addi x3, x0, 66
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 66
function computer:instruction/addi
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
