# addi x14, x15, 87
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 87
function computer:instruction/addi
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 2904
return 1
