# addi x28, x20, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 588
return 1
