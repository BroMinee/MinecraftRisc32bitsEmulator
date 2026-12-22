# sb x15, -1049(x13)
data modify storage computer:alu a set from storage computer:cpu x13
data modify storage computer:alu b set value -1049
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x15
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1060
return 1
