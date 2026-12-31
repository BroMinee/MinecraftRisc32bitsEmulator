# flw f2, 0(x1)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x1
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
