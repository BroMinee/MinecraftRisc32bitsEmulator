# srli x25, x25, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x25
data modify storage computer:cpu shamt set value 16
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 3232
return 1
