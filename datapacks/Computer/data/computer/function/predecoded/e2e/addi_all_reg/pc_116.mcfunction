# addi x30, x29, 30
data modify storage computer:cpu rs1_val set from storage computer:cpu x29
data modify storage computer:cpu imm set value 30
function computer:instruction/addi
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 120
return 1
