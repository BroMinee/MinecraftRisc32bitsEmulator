# addi x27, x6, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 1668
return 1
