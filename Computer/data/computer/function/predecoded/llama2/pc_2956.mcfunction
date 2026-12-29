# srai x12, x14, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu shamt set value 31
function computer:instruction/srai
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 2960
return 1
