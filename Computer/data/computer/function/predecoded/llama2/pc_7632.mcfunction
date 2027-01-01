# sb x23, 0(x20)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x20
data modify storage computer:cpu rs2_val set from storage computer:cpu x23
function computer:instruction/fast/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 7636
return 1
