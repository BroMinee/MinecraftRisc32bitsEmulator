# srli x24, x24, 1
data modify storage computer:cpu rs1_val set from storage computer:cpu x24
data modify storage computer:cpu shamt set value 1
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 8756
return 1
