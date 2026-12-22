# sb x2, -3(x1)
data modify storage computer:alu a set from storage computer:cpu x1
data modify storage computer:alu b set value -3
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x2
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 36
return 1
