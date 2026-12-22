# addi x12, x11, 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 12
function computer:instruction/addi
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 48
return 1
