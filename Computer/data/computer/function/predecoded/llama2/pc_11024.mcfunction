# jalr x1, 0(x20)
data modify storage computer:cpu rs1_val set from storage computer:cpu x20
data modify storage computer:cpu imm set value 0
function computer:instruction/jalr
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set value 11028
data modify storage computer:cpu pc set from storage computer:alu result
return 1
