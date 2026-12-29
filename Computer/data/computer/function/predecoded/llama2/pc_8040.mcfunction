# srai x15, x10, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu shamt set value 31
function computer:instruction/srai
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 8044
return 1
