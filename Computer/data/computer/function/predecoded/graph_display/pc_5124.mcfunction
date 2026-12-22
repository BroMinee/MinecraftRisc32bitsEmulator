# slli x30, x30, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x30
data modify storage computer:cpu shamt set value 2
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x30 set from storage computer:alu result
data modify storage computer:cpu pc set value 5128
return 1
