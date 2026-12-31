# sw x12, 56(x8)
data modify storage computer:alu a set from storage computer:cpu x8
data modify storage computer:alu b set value 56
function computer:alu/int/add
data modify storage computer:cpu _mem_addr set from storage computer:alu result
data modify storage computer:cpu rs2_val set from storage computer:cpu x12
function computer:instruction/fast/sw
execute if score error stats matches 1.. run return 1
data modify storage computer:cpu pc set value 260
return 1
