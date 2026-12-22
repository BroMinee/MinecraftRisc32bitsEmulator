# addi x31, x30, 30
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 30
function computer:instruction/addi
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 124
return 1
