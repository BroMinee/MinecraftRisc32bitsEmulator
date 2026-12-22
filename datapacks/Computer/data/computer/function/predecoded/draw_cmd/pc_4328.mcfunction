# addi x24, x20, 0
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/addi
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 4332
return 1
