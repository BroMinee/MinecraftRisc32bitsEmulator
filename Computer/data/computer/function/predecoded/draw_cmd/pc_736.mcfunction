# slli x16, x17, 9
data modify storage computer:cpu rs1_val set from storage computer:cpu x17
data modify storage computer:cpu shamt set value 9
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x16 set from storage computer:alu result
data modify storage computer:cpu pc set value 740
return 1
