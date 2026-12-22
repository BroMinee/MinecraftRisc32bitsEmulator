# slli x22, x22, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x22
data modify storage computer:cpu shamt set value 16
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x22 set from storage computer:alu result
data modify storage computer:cpu pc set value 2476
return 1
