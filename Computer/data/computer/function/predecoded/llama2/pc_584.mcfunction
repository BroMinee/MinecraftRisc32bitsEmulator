# addi x8, x8, -1120
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value -1120
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 588
return 1
