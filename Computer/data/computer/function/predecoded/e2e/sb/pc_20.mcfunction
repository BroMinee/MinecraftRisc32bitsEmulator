# sb x2, 0(x0)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 24
return 1
