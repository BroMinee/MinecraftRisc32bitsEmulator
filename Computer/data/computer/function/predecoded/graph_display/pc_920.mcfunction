# lw x29, 0(x29)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x29
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x29 set from storage computer:alu result
data modify storage computer:cpu pc set value 924
return 1
