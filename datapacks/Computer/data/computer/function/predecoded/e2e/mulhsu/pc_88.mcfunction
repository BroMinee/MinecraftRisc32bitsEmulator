# mulhsu x21, x19, x20
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu rs2_val set from storage computer:cpu x20
function computer:instruction/mulhsu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x21 set from storage computer:alu result
data modify storage computer:cpu pc set value 92
return 1
