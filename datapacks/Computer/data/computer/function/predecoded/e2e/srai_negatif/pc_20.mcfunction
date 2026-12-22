# srai x5, x2, 15
data modify storage computer:cpu rs1_val set from storage computer:cpu x2
data modify storage computer:cpu shamt set value 15
function computer:instruction/srai
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
