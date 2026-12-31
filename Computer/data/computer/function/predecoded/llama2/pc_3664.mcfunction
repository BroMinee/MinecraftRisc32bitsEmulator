# sw x0, 0(x30)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x30
data modify storage computer:cpu rs2_val set from storage computer:cpu x0
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3668
return 1
