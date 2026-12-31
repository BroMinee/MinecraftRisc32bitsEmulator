# lw x24, 0(x17)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x17
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x24 set from storage computer:alu result
data modify storage computer:cpu pc set value 1292
return 1
