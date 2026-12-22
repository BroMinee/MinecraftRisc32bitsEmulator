# sh x14, -1052(x10)
data modify storage computer:alu a set from storage computer:cpu x10
data modify storage computer:alu b set value -1052
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x14
function computer:instruction/sh
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 1116
return 1
