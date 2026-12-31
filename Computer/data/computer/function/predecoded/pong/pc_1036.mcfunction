# lw x9, 0(x23)
data modify storage computer:cpu _mem_addr set from storage computer:cpu x23
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x9 set from storage computer:alu result
data modify storage computer:cpu pc set value 1040
return 1
