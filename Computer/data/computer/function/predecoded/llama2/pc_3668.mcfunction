# addi x28, x28, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x28
data modify storage computer:cpu imm set value 2
function computer:instruction/addi
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 3672
return 1
