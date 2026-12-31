# flw f15, 1512(x29)
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1512
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2148
return 1
