# lw x12, 0(x13)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x13
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x12 set from storage computer:alu result
data modify storage computer:cpu pc set value 12424
return 1
