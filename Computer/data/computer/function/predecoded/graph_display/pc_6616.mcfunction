# sltiu x18, x31, 64
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu imm set value 64
function computer:instruction/sltiu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x18 set from storage computer:alu result
data modify storage computer:cpu pc set value 6620
return 1
