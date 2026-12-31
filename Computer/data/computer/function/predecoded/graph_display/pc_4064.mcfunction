# flw f30, 1456(x27)
data modify storage computer:alu a set from storage computer:cpu x27
data modify storage computer:alu b set value 1456
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f30 set from storage computer:alu result
data modify storage computer:cpu pc set value 4068
return 1
