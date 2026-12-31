# lbu x14, 0(x14)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x14
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 11804
return 1
