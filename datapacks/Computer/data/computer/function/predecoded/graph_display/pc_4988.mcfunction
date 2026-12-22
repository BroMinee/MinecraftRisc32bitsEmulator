# addi x9, x17, -3
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -3
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 4992
return 1
