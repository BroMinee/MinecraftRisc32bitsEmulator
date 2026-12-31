# sw x10, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x10
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1120
return 1
