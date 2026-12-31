# flw f15, 0(x9)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x9
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 3304
return 1
