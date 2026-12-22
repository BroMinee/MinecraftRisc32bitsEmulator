# addi x30, x30, 1024
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 1024
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 988
return 1
