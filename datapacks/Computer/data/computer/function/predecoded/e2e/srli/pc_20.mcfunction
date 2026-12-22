# srli x5, x1, 31
data modify storage computer:cpu rs1_val set from storage computer:cpu x1
data modify storage computer:cpu shamt set value 31
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 24
return 1
