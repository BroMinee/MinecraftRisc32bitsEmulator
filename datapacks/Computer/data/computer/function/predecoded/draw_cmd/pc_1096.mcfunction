# slli x30, x30, 10
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu shamt set value 10
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 1100
return 1
