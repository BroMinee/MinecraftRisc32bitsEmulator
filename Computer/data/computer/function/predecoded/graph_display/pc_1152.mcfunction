# flw f14, 1520(x15)
data modify storage computer:alu a set from storage computer:cpu x15
data modify storage computer:alu b set value 1520
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
function computer:instruction/fast/flw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu f14 set from storage computer:alu result
data modify storage computer:cpu pc set value 1156
return 1
