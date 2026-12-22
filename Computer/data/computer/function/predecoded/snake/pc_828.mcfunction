# slli x14, x27, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x27
data modify storage computer:cpu shamt set value 1
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 832
return 1
