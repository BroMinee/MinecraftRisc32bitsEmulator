# addi x22, x0, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu imm set value 10
function computer:instruction/addi
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 5280
return 1
