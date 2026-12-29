# sub x31, x12, x17
data modify storage computer:cpu rs1_val set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x17
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 9200
return 1
