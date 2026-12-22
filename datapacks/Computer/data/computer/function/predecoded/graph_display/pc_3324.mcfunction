# addi x15, x2, 27
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 27
function computer:instruction/addi
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3328
return 1
