# flw f15, -1796(x25)
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value -1796
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 156
return 1
