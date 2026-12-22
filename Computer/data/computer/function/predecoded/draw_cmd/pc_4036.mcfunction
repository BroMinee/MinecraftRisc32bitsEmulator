# sub x24, x9, x26
data modify storage computer:cpu rs1_val set from storage computer:cpu x9
data modify storage computer:cpu rs2_val set from storage computer:cpu x26
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 4040
return 1
