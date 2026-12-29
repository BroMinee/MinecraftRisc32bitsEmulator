# sltu x12, x11, x15
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 2904
return 1
