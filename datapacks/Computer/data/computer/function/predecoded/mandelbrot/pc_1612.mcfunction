# addi x2, x2, -48
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value -48
function computer:instruction/addi
data modify storage computer:cpu x2 set from storage computer:alu result
data modify storage computer:cpu pc set value 1616
return 1
