# sltiu x23, x22, -5
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu imm set value -5
function computer:instruction/sltiu
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 88
return 1
