# sltiu x9, x30, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 8596
return 1
