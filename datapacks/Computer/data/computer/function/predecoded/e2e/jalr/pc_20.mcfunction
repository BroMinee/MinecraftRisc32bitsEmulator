# jalr x5, 4(x2)
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu imm set value 4
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set value 24
data modify storage computer:cpu pc set from storage computer:alu result
return 1
