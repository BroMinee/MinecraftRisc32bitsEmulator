# sub x6, x0, x0
data modify storage computer:cpu rs1_val set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x6 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
