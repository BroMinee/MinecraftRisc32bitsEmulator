# sub x12, x12, x14
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1192
return 1
