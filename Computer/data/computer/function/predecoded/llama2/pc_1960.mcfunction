# flw f8, 0(x27)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f8 set from storage computer:alu result
data modify storage computer:cpu pc set value 1964
return 1
