# srli x5, x14, 8
data modify storage computer:cpu rs1_val set from storage computer:cpu x14
data modify storage computer:cpu shamt set value 8
function computer:instruction/srli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x5 set from storage computer:alu result
data modify storage computer:cpu pc set value 8428
return 1
