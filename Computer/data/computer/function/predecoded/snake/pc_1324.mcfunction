# lbu x17, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lbu
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x17 set from storage computer:alu result
data modify storage computer:cpu pc set value 1328
return 1
