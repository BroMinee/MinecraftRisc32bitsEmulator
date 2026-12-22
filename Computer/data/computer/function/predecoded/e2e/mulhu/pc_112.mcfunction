# addi x26, x26, 564
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu imm set value 564
function computer:instruction/addi
data modify storage computer:cpu x26 set from storage computer:alu result
data modify storage computer:cpu pc set value 116
return 1
