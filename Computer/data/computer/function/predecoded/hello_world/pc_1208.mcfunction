# sltiu x14, x11, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1212
return 1
