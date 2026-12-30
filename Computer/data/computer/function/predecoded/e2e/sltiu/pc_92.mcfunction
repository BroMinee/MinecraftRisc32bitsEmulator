# sltiu x25, x24, -1
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu imm set value -1
function computer:instruction/sltiu
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 96
return 1
