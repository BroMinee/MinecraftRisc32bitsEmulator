# jalr x3, 0(x2)
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set value 12
data modify storage computer:cpu pc set from storage computer:alu result
return 1
