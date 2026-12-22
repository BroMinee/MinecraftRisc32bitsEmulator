# addi x18, x17, 18
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value 18
function computer:instruction/addi
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 72
return 1
