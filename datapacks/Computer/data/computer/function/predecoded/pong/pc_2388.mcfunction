# addi x8, x22, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value 8
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 2392
return 1
