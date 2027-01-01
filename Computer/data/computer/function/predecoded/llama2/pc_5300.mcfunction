# lbu x23, 0(x27)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x27
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x23 set from storage computer:alu result
data modify storage computer:cpu pc set value 5304
return 1
