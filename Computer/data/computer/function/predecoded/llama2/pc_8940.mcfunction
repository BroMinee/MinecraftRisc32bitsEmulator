# sub x8, x19, x18
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x18
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x8 set from storage computer:alu result
data modify storage computer:cpu pc set value 8944
return 1
