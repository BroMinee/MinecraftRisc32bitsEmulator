# lbu x3, 4(x0)
data modify storage computer:cpu _mem_addr set value 4
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x3 set from storage computer:alu result
data modify storage computer:cpu pc set value 12
return 1
