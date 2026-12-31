# lw x14, 0(x12)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x12
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x14 set from storage computer:alu result
data modify storage computer:cpu pc set value 10472
return 1
