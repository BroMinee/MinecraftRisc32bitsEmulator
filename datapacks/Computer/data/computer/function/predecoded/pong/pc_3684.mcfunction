# slli x15, x19, 16
data modify storage computer:cpu rs1_val set from storage computer:cpu x19
data modify storage computer:cpu shamt set value 16
function computer:instruction/slli
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3688
return 1
