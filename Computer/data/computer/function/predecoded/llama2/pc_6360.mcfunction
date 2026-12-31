# flw f14, 0(x20)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x20
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 6364
return 1
