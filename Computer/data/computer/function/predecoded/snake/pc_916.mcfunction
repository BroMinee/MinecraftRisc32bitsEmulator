# sh x25, 0(x28)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x28
data modify storage computer:cpu rs2_val set from storage computer:cpu x25
function computer:instruction/fast/sh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 920
return 1
