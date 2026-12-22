# sub x28, x25, x24
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu rs2_val set from storage computer:cpu x24
function computer:instruction/sub
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 2760
return 1
