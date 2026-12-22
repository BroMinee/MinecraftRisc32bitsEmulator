# sub x19, x22, x19
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x19
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 1200
return 1
