# sltiu x17, x8, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu imm set value 10
function computer:instruction/sltiu
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 4296
return 1
