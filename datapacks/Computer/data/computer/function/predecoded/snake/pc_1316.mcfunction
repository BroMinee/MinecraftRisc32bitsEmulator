# srli x12, x11, 22
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu shamt set value 22
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 1320
return 1
