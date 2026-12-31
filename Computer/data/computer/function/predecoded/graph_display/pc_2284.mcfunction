# flw f23, 1480(x29)
data modify storage computer:alu a set from storage computer:cpu x29
data modify storage computer:alu b set value 1480
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f23 set from storage computer:alu result
data modify storage computer:cpu pc set value 2288
return 1
