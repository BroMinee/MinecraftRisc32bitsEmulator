# lw x11, 0(x11)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x11
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x11 set from storage computer:alu result
data modify storage computer:cpu pc set value 6796
return 1
