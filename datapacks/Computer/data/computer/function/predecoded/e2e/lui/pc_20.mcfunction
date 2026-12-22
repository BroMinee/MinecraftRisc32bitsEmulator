# addi x3, x3, 2047
data modify storage computer:cpu rs1_val set from storage computer:cpu x3
data modify storage computer:cpu imm set value 2047
function computer:instruction/addi
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
