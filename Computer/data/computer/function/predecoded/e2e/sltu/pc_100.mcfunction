# sltu x25, x23, x22
data modify storage computer:cpu rs1_val set from storage computer:cpu x23
data modify storage computer:cpu rs2_val set from storage computer:cpu x22
function computer:instruction/sltu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 104
return 1
