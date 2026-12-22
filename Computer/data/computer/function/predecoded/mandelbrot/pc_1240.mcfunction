# sltiu x5, x6, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x6
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 1244
return 1
