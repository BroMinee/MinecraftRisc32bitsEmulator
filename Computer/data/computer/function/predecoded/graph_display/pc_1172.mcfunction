# addi x21, x0, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value -1
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 1176
return 1
