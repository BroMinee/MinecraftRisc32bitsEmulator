# slli x15, x10, 2
data modify storage computer:cpu rs1_val set from storage computer:cpu x10
data modify storage computer:cpu shamt set value 2
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 9200
return 1
