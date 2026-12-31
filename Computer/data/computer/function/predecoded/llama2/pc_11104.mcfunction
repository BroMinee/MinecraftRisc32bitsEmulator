# lbu x10, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x10 set from storage computer:alu result
data modify storage computer:cpu pc set value 11108
return 1
