# slli x12, x11, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu shamt set value 6
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 6796
return 1
