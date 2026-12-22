# mulhsu x24, x22, x23
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/mulhsu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 104
return 1
