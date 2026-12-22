# addi x30, x12, 4
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 4
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 3704
return 1
