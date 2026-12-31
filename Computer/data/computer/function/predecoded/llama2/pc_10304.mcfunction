# sltiu x14, x14, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 10308
return 1
