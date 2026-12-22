# sltiu x20, x20, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x20 set from storage computer:alu result
data modify storage computer:cpu pc set value 5004
return 1
