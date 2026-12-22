# lhu x10, -1086(x19)
data modify storage computer:alu a set from storage computer:cpu x19
data modify storage computer:alu b set value -1086
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 792
return 1
