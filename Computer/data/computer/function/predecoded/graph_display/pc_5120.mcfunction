# sltiu x30, x30, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 5124
return 1
