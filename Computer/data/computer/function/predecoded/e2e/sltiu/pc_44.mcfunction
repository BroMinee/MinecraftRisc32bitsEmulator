# sltiu x13, x12, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value -1
function computer:instruction/sltiu
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 48
return 1
