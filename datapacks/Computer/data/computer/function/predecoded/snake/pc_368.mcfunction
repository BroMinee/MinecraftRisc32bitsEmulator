# srli x14, x11, 22
data modify storage computer:cpu rs1_val set from storage computer:cpu x11
data modify storage computer:cpu shamt set value 22
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 372
return 1
