# addi x26, x25, 26
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 26
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 104
return 1
