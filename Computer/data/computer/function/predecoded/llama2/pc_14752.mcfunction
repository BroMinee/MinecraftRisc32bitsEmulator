# sb x16, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
data modify storage computer:cpu rs2_val set from storage computer:cpu x16
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 14756
return 1
