# slli x15, x8, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x8
data modify storage computer:cpu shamt set value 2
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 6328
return 1
