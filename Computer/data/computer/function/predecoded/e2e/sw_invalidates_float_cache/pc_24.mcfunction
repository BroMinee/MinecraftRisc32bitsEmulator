# flw f1, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f1 set from storage computer:alu result
data modify storage computer:cpu pc set value 28
return 1
