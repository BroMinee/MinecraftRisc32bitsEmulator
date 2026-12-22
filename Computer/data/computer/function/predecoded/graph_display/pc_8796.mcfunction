# srli x14, x13, 12
data modify storage computer:cpu rs1_val set from storage computer:cpu x13
data modify storage computer:cpu shamt set value 12
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 8800
return 1
