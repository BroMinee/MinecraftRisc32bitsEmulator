# sub x21, x10, x12
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 4336
return 1
