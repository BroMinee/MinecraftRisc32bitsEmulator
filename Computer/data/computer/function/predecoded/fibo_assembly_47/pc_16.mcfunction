# lw x7, 116(x0)
data modify storage computer:cpu _mem_addr set value 116
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x7 set from storage computer:alu result
data modify storage computer:cpu pc set value 20
return 1
