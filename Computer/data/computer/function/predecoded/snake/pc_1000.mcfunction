# srli x28, x17, 6
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu shamt set value 6
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x28 set from storage computer:alu result
data modify storage computer:cpu pc set value 1004
return 1
