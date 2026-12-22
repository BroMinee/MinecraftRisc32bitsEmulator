# addi x27, x0, 112
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 112
function computer:instruction/addi
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 976
return 1
