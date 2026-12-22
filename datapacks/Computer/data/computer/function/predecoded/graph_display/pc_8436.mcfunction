# addi x9, x0, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 9
function computer:instruction/addi
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 8440
return 1
