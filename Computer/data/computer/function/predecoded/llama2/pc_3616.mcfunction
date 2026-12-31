# sw x30, 228(x2)
data modify storage computer:alu a set from storage computer:cpu x2
data modify storage computer:alu b set value 228
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x30
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 3620
return 1
