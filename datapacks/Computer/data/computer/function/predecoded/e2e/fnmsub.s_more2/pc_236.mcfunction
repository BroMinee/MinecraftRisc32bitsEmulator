# addi x1, x1, -1671
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value -1671
function computer:instruction/addi
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 240
return 1
