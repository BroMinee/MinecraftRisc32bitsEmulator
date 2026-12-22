# addi x8, x0, 1000
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 1000
function computer:instruction/addi
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
