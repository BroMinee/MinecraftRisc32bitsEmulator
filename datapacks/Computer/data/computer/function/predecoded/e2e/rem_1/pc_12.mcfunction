# rem x4, x2, x1
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/rem
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x4 set from storage computer:alu result
data modify storage computer:cpu pc set value 16
return 1
