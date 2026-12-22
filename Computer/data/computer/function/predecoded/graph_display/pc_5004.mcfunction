# addi x19, x17, -7
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu imm set value -7
function computer:instruction/addi
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 5008
return 1
