# sb x31, -948(x26)
data modify storage computer:alu a set from storage computer:cpu x26
data modify storage computer:alu b set value -948
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x31
function computer:instruction/sb
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 404
return 1
