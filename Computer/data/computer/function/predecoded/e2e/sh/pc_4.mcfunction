# sh x1, 8(x0)
data modify storage computer:cpu _mem_addr set value 8
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8
return 1
