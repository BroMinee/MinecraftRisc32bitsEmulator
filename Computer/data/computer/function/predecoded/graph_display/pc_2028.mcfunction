# flw f15, 1508(x25)
data modify storage computer:alu a set from storage computer:cpu x25
data modify storage computer:alu b set value 1508
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f15 set from storage computer:alu result
data modify storage computer:cpu pc set value 2032
return 1
