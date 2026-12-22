# addi x21, x5, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x5
data modify storage computer:cpu imm set value -5
function computer:instruction/addi
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 5104
return 1
