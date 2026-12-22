# addi x25, x25, 1656
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 1656
function computer:instruction/addi
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 108
return 1
