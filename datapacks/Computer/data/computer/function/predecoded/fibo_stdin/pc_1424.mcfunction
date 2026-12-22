# slli x14, x15, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x15
data modify storage computer:cpu shamt set value 6
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1428
return 1
