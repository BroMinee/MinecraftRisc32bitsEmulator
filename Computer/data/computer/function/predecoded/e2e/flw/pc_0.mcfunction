# flw f2, 0(x0)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f2 set from storage computer:alu result
data modify storage computer:cpu pc set value 4
return 1
