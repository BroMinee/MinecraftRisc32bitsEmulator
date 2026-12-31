# sltiu x20, x9, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu imm set value 2
function computer:instruction/sltiu
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 5000
return 1
