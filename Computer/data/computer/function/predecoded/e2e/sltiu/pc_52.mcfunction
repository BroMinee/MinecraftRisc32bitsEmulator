# sltiu x15, x14, 2047
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2047
function computer:instruction/sltiu
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 56
return 1
