# addi x25, x0, 57
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 57
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 1712
return 1
