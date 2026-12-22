# slli x31, x31, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x31
data modify storage computer:cpu shamt set value 2
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x31 set from storage computer:alu result
data modify storage computer:cpu pc set value 1380
return 1
