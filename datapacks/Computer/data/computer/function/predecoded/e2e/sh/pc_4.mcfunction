# sh x1, 8(x0)
data modify storage computer:alu a set from storage computer:cpu x0
data modify storage computer:alu b set value 8
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x1
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 8
return 1
