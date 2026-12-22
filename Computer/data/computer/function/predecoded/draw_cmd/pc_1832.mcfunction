# addi x25, x24, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 1836
return 1
