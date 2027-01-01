# sb x11, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
data modify storage computer:cpu rs2_val set from storage computer:cpu x11
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 15008
return 1
