# addi x21, x16, 2020
data modify storage computer:cpu rs1_val set from storage computer:cpu x16
data modify storage computer:cpu imm set value 2020
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 68
return 1
