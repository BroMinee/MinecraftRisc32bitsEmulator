# sltiu x7, x6, 42
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 42
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
