# addi x16, x16, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 1408
return 1
