# sltiu x14, x14, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 2
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1508
return 1
