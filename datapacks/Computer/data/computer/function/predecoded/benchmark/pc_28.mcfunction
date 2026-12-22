# sltiu x29, x7, 100
data modify storage computer:cpu rs1_val set from storage computer:cpu x7
data modify storage computer:cpu imm set value 100
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 32
return 1
