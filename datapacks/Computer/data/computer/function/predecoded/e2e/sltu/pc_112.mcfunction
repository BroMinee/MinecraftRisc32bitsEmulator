# sltu x28, x26, x27
data modify storage computer:cpu rs1_val set from storage computer:cpu x26
data modify storage computer:cpu rs2_val set from storage computer:cpu x27
function computer:instruction/sltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 116
return 1
