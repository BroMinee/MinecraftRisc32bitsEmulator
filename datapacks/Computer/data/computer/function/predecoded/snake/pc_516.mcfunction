# addi x14, x25, 768
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu imm set value 768
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 520
return 1
