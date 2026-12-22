# sltiu x10, x10, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu imm set value 1
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 4300
return 1
