# sltiu x3, x1, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu imm set value 10
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
