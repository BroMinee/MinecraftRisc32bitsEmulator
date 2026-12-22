# addi x27, x26, 27
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 27
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 108
return 1
