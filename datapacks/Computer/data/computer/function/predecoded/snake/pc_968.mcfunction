# lhu x14, -1048(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value -1048
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 972
return 1
