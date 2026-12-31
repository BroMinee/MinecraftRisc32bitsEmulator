# lw x25, 852(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 852
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/lw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu x25 set from storage computer:alu result
data modify storage computer:cpu pc set value 3944
return 1
