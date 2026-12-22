# sub x19, x26, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x19 set from storage computer:alu result
data modify storage computer:cpu pc set value 3532
return 1
