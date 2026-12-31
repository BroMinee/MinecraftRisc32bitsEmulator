# sltiu x27, x15, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x27 set from storage computer:alu result
data modify storage computer:cpu pc set value 2044
return 1
