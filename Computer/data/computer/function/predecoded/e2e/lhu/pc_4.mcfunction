# lhu x1, 0(x0)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x0
function computer:instruction/fast/lhu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x1 set from storage computer:alu result
data modify storage computer:cpu pc set value 8
return 1
