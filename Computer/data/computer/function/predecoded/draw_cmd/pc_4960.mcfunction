# sltiu x12, x12, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 4964
return 1
