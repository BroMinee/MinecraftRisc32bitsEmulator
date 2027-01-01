# sw x28, 0(x2)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x2
data modify storage computer:cpu rs2_val set from storage computer:cpu x28
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 11576
return 1
