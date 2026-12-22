# srai x13, x13, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu shamt set value 31
function computer:instruction/srai
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x13 set from storage computer:alu result
data modify storage computer:cpu pc set value 3260
return 1
