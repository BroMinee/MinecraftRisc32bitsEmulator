# sb x15, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1384
return 1
