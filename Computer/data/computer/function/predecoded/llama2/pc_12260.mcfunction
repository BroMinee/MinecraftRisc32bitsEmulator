# lbu x15, 0(x10)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x10
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x15 set from storage computer:alu result
data modify storage computer:cpu pc set value 12264
return 1
