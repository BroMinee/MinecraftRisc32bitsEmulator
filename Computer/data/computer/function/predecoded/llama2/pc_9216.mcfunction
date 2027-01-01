# sltiu x18, x7, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 9220
return 1
