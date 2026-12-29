# addi x13, x13, 192
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu imm set value 192
function computer:instruction/addi
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 4244
return 1
